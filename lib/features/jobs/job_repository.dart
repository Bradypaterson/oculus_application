import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../settings/company_settings.dart';
import 'job_address.dart';
import 'job_status.dart';

/// One job by id; null if it was deleted.
final jobProvider = StreamProvider.family<Job?, String>((ref, id) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.jobs)..where((j) => j.id.equals(id)))
      .watchSingleOrNull()
      .map((j) => (j == null || j.deletedAt != null) ? null : j);
});

final jobRepositoryProvider = Provider<JobRepository>(
  (ref) => JobRepository(ref.watch(databaseProvider)),
);

/// All job writes go through here. Every change marks the row
/// syncStatus = 'pending' so the sync engine knows to upload it later.
class JobRepository {
  JobRepository(this._db);
  final AppDatabase _db;

  /// Creates the job AND its checklist, copied from the work type's template.
  Future<String> create({
    required String clientName,
    required List<JobAddress> addresses,
    String? claimNumber,
    required String jobCategory,
    required String workType,
    required JobStatus status,
    required DateTime startAt,
    required DateTime endAt,
    required List<TemplateItem> checklist,
    String? clientPhone,
    String? insuranceCarrier,
    String? adjusterName,
    String? branch,
    String? notes,
  }) async {
    final id = const Uuid().v4();
    await _db.transaction(() async {
      await _db.into(_db.jobs).insert(
            JobsCompanion.insert(
              id: id,
              clientName: clientName,
              propertyAddress: mainAddress(addresses),
              addressesJson: Value(encodeAddresses(addresses)),
              lossType: workType,
              jobCategory: Value(jobCategory),
              claimNumber: Value(claimNumber),
              status: Value(status.dbValue),
              startAt: Value(startAt),
              endAt: Value(endAt),
              clientPhone: Value(clientPhone),
              insuranceCarrier: Value(insuranceCarrier),
              adjusterName: Value(adjusterName),
              branch: Value(branch),
              notes: Value(notes),
            ),
          );
      await _insertChecklist(id, workType, checklist);
    });
    return id;
  }

  Future<void> update(
    String id, {
    required String clientName,
    required List<JobAddress> addresses,
    String? claimNumber,
    required String jobCategory,
    required String workType,
    required JobStatus status,
    // Null keeps a job unscheduled.
    required DateTime? startAt,
    required DateTime? endAt,
    required List<TemplateItem> checklist,
    String? clientPhone,
    String? insuranceCarrier,
    String? adjusterName,
    String? branch,
    String? notes,
  }) async {
    await _db.transaction(() async {
      final existing = await (_db.select(_db.jobs)
            ..where((j) => j.id.equals(id)))
          .getSingle();

      await (_db.update(_db.jobs)..where((j) => j.id.equals(id))).write(
        JobsCompanion(
          clientName: Value(clientName),
          propertyAddress: Value(mainAddress(addresses)),
          addressesJson: Value(encodeAddresses(addresses)),
          claimNumber: Value(claimNumber),
          jobCategory: Value(jobCategory),
          lossType: Value(workType),
          status: Value(status.dbValue),
          startAt: Value(startAt),
          endAt: Value(endAt),
          clientPhone: Value(clientPhone),
          insuranceCarrier: Value(insuranceCarrier),
          adjusterName: Value(adjusterName),
          branch: Value(branch),
          notes: Value(notes),
          updatedAt: Value(DateTime.now()),
          syncStatus: const Value('pending'),
        ),
      );

      // If the work type changed and nothing has been ticked yet, swap in the
      // new work type's checklist. Once work has started, the checklist stays.
      if (existing.lossType != workType) {
        final started = await (_db.select(_db.checklistItems)
              ..where((c) =>
                  c.jobId.equals(id) &
                  c.completedAt.isNotNull() &
                  c.deletedAt.isNull()))
            .get();
        if (started.isEmpty) {
          await (_db.update(_db.checklistItems)
                ..where((c) => c.jobId.equals(id) & c.deletedAt.isNull()))
              .write(
            ChecklistItemsCompanion(
              deletedAt: Value(DateTime.now()),
              syncStatus: const Value('pending'),
            ),
          );
          await _insertChecklist(id, workType, checklist);
        }
      }
    });
  }

  /// Quick status change from the details screen.
  Future<void> setStatus(String id, JobStatus status) async {
    await (_db.update(_db.jobs)..where((j) => j.id.equals(id))).write(
      JobsCompanion(
        status: Value(status.dbValue),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }

  /// Records that the homeowner agreed to photos, scans and voice notes.
  Future<void> setConsent(
    String id, {
    required String agreedBy,
    required String recordedBy,
  }) =>
      _writeConsent(id, agreedBy, recordedBy, DateTime.now());

  Future<void> clearConsent(String id) => _writeConsent(id, null, null, null);

  Future<void> _writeConsent(
    String id,
    String? agreedBy,
    String? recordedBy,
    DateTime? at,
  ) async {
    await (_db.update(_db.jobs)..where((j) => j.id.equals(id))).write(
      JobsCompanion(
        consentName: Value(agreedBy),
        consentBy: Value(recordedBy),
        consentAt: Value(at),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }

  /// Soft delete: the row stays so the deletion can sync to the cloud.
  Future<void> softDelete(String id) async {
    await (_db.update(_db.jobs)..where((j) => j.id.equals(id))).write(
      JobsCompanion(
        deletedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }

  Future<void> _insertChecklist(
    String jobId,
    String workType,
    List<TemplateItem> items,
  ) async {
    for (var i = 0; i < items.length; i++) {
      final item = items[i];
      await _db.into(_db.checklistItems).insert(
            ChecklistItemsCompanion.insert(
              id: const Uuid().v4(),
              jobId: jobId,
              templateKey: workType,
              title: item.title,
              section: Value(item.section),
              proof: Value(item.proof.dbValue),
              sortOrder: Value(i),
              isCritical: Value(item.critical),
            ),
          );
    }
  }
}

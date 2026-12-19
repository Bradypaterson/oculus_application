import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../settings/company_settings.dart';

final checklistRepositoryProvider = Provider<ChecklistRepository>(
  (ref) => ChecklistRepository(ref.watch(databaseProvider)),
);

/// done / total checklist steps for every job, keyed by job id.
final checklistProgressProvider =
    StreamProvider<Map<String, ({int done, int total})>>((ref) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.checklistItems)..where((c) => c.deletedAt.isNull());
  return query.watch().map((rows) {
    final result = <String, ({int done, int total})>{};
    for (final r in rows) {
      final cur = result[r.jobId] ?? (done: 0, total: 0);
      result[r.jobId] = (
        done: cur.done + (r.completedAt != null ? 1 : 0),
        total: cur.total + 1,
      );
    }
    return result;
  });
});

class ChecklistRepository {
  ChecklistRepository(this._db);
  final AppDatabase _db;

  Stream<List<ChecklistItem>> watchItems(String jobId) {
    final query = _db.select(_db.checklistItems)
      ..where((c) => c.jobId.equals(jobId) & c.deletedAt.isNull())
      ..orderBy([(c) => OrderingTerm.asc(c.sortOrder)]);
    return query.watch();
  }

  Future<void> complete(String itemId,
      {required String by, String? note, String? photoId}) async {
    await (_db.update(_db.checklistItems)..where((c) => c.id.equals(itemId)))
        .write(
      ChecklistItemsCompanion(
        completedAt: Value(DateTime.now()),
        completedBy: Value(by),
        note: note == null ? const Value.absent() : Value(note),
        proofPhotoId:
            photoId == null ? const Value.absent() : Value(photoId),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }

  Future<void> uncomplete(String itemId) async {
    await (_db.update(_db.checklistItems)..where((c) => c.id.equals(itemId)))
        .write(
      ChecklistItemsCompanion(
        completedAt: const Value<DateTime?>(null),
        completedBy: const Value<String?>(null),
        proofPhotoId: const Value<String?>(null),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }

  Future<void> setNote(String itemId, String? note) async {
    await (_db.update(_db.checklistItems)..where((c) => c.id.equals(itemId)))
        .write(
      ChecklistItemsCompanion(
        note: Value<String?>(note),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }

  /// A one-off step added to a single job (the template is not changed).
  Future<void> addItem(
    String jobId, {
    required String templateKey,
    required String title,
    required String section,
    required bool critical,
    required ProofType proof,
  }) async {
    final existing = await (_db.select(_db.checklistItems)
          ..where((c) => c.jobId.equals(jobId)))
        .get();
    final next = existing.isEmpty
        ? 0
        : existing.map((e) => e.sortOrder).reduce((a, b) => a > b ? a : b) + 1;
    await _db.into(_db.checklistItems).insert(
          ChecklistItemsCompanion.insert(
            id: const Uuid().v4(),
            jobId: jobId,
            templateKey: templateKey,
            title: title,
            section: Value(section),
            proof: Value(proof.dbValue),
            sortOrder: Value(next),
            isCritical: Value(critical),
          ),
        );
  }
}

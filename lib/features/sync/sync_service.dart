
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../../data/local_data_guard.dart';
import '../photos/photo_repository.dart' show existingPhotoFile;

final syncServiceProvider = Provider<SyncService>(
  (ref) => SyncService(ref.watch(databaseProvider)),
);

const photoBucket = 'job-photos';
const _pageSize = 500;
const _batchSize = 50;

/// What the last sync brought in that this phone didn't have yet.
class SyncNews {
  final Set<String> newJobIds = {};
  final List<({String jobId, String userId})> assignments = [];
}

/// Moves data between this device's database and Supabase.
///
/// PUSH  sends every local row whose syncStatus is not 'synced', then marks it
///       synced (only if it was not edited again while it was uploading).
/// PULL  asks for every row changed since the last pull (the server stamps
///       updated_at) and applies it locally. A local row that is still waiting
///       to be pushed is never overwritten.
///
/// Order matters because of foreign keys: jobs come first, and photos before
/// checklist items (a checklist item can point at a proof photo).
class SyncService {
  SyncService(this._db);
  final AppDatabase _db;

  static const _store = FlutterSecureStorage();
  bool _running = false;

  /// Who is signed in. Hours belong to one person, not the whole company.
  String _userId = '';
  SyncNews _news = SyncNews();

  /// True while a table downloads for the first time. Everything is "new" then,
  /// so none of it is news.
  bool _firstDownload = false;

  /// Returns the news so far and starts a fresh list. Works after a failed sync
  /// too, because what did arrive won't arrive again.
  SyncNews takeNews() {
    final news = _news;
    _news = SyncNews();
    return news;
  }

  sb.SupabaseClient get _client => sb.Supabase.instance.client;

  /// Throws on the first failure so the screen can show it. Anything that did
  /// not get through stays marked pending and is retried next time.
  Future<void> run({
    required String companyId,
    required String userId,
    required bool canManage,
  }) async {
    if (_running) return;
    _running = true;
    _userId = userId;
    try {
      await _push(companyId, canManage);
      await _pull(companyId);
      await _pullTime(companyId);
    } finally {
      _running = false;
    }
  }

  /// How many local rows are still waiting to upload.
  Future<int> pendingCount() async {
    final jobs = await (_db.select(_db.jobs)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    final crew = await (_db.select(_db.jobAssignments)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    final items = await (_db.select(_db.checklistItems)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    final photos = await (_db.select(_db.photos)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    final rooms = await (_db.select(_db.rooms)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    final affected = await (_db.select(_db.affectedItems)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    final selections = await (_db.select(_db.customerSelections)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    final time = await _waitingTime();
    final equipment = await (_db.select(_db.equipmentLogs)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    final signed = await (_db.select(_db.signatures)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    final moisture = await (_db.select(_db.moistureReadings)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    return jobs.length +
        moisture.length +
        time.length +
        equipment.length +
        signed.length +
        affected.length +
        selections.length +
        crew.length +
        items.length +
        photos.length +
        rooms.length;
  }

  // ------------------------------------------------------------------ push

  Future<void> _push(String companyId, bool canManage) async {
    Object? firstError;
    Future<void> guard(Future<void> Function() step) async {
      try {
        await step();
      } catch (e) {
        firstError ??= e;
      }
    }

    // Only owners and managers change jobs, crew or add checklist steps.
    // Everyone can push checklist ticks, photos, equipment, moisture readings
    // and affected items.
    // Each step is on its own, so a problem with one never holds up the rest.
    if (canManage) await guard(() => _pushJobs(companyId));
    // After jobs: a shift can be on a job made on this phone.
    await guard(_pushTime);
    if (canManage) await guard(() => _pushSignatures(companyId));
    await guard(() => _pushEquipment(companyId));
    await guard(() => _pushMoisture(companyId));
    if (canManage) await guard(() => _pushRooms(companyId));
    if (canManage) await guard(() => _pushSelections(companyId));
    await guard(() => _pushItems(companyId));
    await guard(() => _pushPhotos(companyId));
    if (canManage) await guard(() => _pushCrew(companyId));
    await guard(() => _pushChecklist(companyId, canManage));

    if (firstError != null) throw firstError!;
  }

  Future<List<TimeEntry>> _waitingTime() => (_db.select(_db.timeEntries)
        ..where((t) =>
            t.userId.equals(_userId) & t.syncStatus.isNotValue('synced')))
      .get();

  /// The server answers with what it holds, and that is what the phone keeps.
  /// So if an owner corrected the shift meanwhile, the correction wins.
  Future<void> _pushTime() async {
    for (final r in await _waitingTime()) {
      final saved = await _client.rpc<Map<String, dynamic>>(
        'push_time_entry',
        params: {
          'p_id': r.id,
          'p_in': _iso(r.clockInAt),
          'p_out': _iso(r.clockOutAt),
          'p_out_typed': r.outTyped,
          'p_job': r.jobId,
        },
      );
      await _db.transaction(() async {
        final now = await (_db.select(_db.timeEntries)
              ..where((t) => t.id.equals(r.id)))
            .getSingleOrNull();
        // Checked out while this was uploading: leave it for the next round.
        if (now == null || now.clockOutAt != r.clockOutAt) return;
        await _saveTime(saved);
      });
    }
  }

  Future<void> _pullTime(String companyId) async {
    final key = syncCursorKey('time_entries_$_userId', companyId);
    // Nothing here (new phone, or the data was cleared): start from the top.
    final any = await (_db.select(_db.timeEntries)
          ..where((t) => t.userId.equals(_userId))
          ..limit(1))
        .get();
    var cursor = (any.isEmpty ? null : await _store.read(key: key)) ??
        '1970-01-01T00:00:00.000Z';

    while (true) {
      final rows = await _client
          .from('time_entries')
          .select()
          .eq('user_id', _userId)
          .gte('updated_at', cursor)
          .order('updated_at')
          .order('id')
          .limit(_pageSize);
      if (rows.isEmpty) break;
      await _db.transaction(() async {
        for (final m in rows) {
          final local = await (_db.select(_db.timeEntries)
                ..where((t) => t.id.equals(m['id'] as String)))
              .getSingleOrNull();
          if (local != null && local.syncStatus != 'synced') continue;
          await _saveTime(m);
        }
      });
      final newest = DateTime.parse(rows.last['updated_at'] as String)
          .toUtc()
          .toIso8601String();
      final advanced = DateTime.parse(newest).isAfter(DateTime.parse(cursor));
      cursor = newest;
      await _store.write(key: key, value: cursor);
      if (rows.length < _pageSize || !advanced) break;
    }
  }

  Future<void> _saveTime(Map<String, dynamic> m) =>
      _db.into(_db.timeEntries).insertOnConflictUpdate(
            TimeEntriesCompanion(
              id: Value(m['id'] as String),
              userId: Value(m['user_id'] as String),
              clockInAt: Value(_dt(m['clock_in_at'])!),
              clockOutAt: Value(_dt(m['clock_out_at'])),
              outTyped: Value(m['out_typed'] == true),
              jobId: Value(m['job_id'] as String?),
              createdAt: Value(_dt(m['created_at']) ?? DateTime.now()),
              updatedAt: Value(_dt(m['updated_at']) ?? DateTime.now()),
              deletedAt: Value(_dt(m['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );

  Future<void> _pushJobs(String companyId) async {
    final rows = await (_db.select(_db.jobs)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    for (final batch in _chunks(rows)) {
      await _client.from('jobs').upsert([
        for (final r in batch)
          {
            'id': r.id,
            'company_id': companyId,
            'claim_number': r.claimNumber,
            'client_name': r.clientName,
            'client_phone': r.clientPhone,
            'property_address': r.propertyAddress,
            'loss_type': r.lossType,
            'job_category': r.jobCategory,
            'priority': r.priority,
            'status': r.status,
            'start_at': _iso(r.startAt),
            'end_at': _iso(r.endAt),
            'branch': r.branch,
            'insurance_carrier': r.insuranceCarrier,
            'adjuster_name': r.adjusterName,
            'crew_lead_id': r.crewLeadId,
            'notes': r.notes,
            'addresses_json': r.addressesJson,
            'weather_temp_c': r.weatherTempC,
            'weather_humidity': r.weatherHumidity,
            'weather_dew_point_c': r.weatherDewPointC,
            'weather_at': _iso(r.weatherAt),
            'weather_place': r.weatherPlace,
            'consent_name': r.consentName,
            'consent_by': r.consentBy,
            'consent_at': _iso(r.consentAt),
            'created_at': _iso(r.createdAt),
            'deleted_at': _iso(r.deletedAt),
          },
      ]);
      for (final r in batch) {
        await (_db.update(_db.jobs)
              ..where((t) => t.id.equals(r.id) & t.updatedAt.equals(r.updatedAt)))
            .write(const JobsCompanion(syncStatus: Value('synced')));
      }
    }
  }

  Future<void> _pushRooms(String companyId) async {
    final rows = await (_db.select(_db.rooms)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    for (final batch in _chunks(rows)) {
      await _client.from('rooms').upsert([
        for (final r in batch)
          {
            'id': r.id,
            'company_id': companyId,
            'job_id': r.jobId,
            'name': r.name,
            'length_ft': r.lengthFt,
            'width_ft': r.widthFt,
            'height_ft': r.heightFt,
            'door_count': r.doorCount,
            'window_count': r.windowCount,
            'cut_height_ft': r.cutHeightFt,
            'scan_source': r.scanSource,
            'floor_area_sqft': r.floorAreaSqFt,
            'wall_area_sqft': r.wallAreaSqFt,
            'perimeter_ft': r.perimeterFt,
            'plan_json': r.planJson,
            'notes': r.notes,
            'created_at': _iso(r.createdAt),
            'deleted_at': _iso(r.deletedAt),
          },
      ]);
      for (final r in batch) {
        await (_db.update(_db.rooms)
              ..where((t) => t.id.equals(r.id) & t.updatedAt.equals(r.updatedAt)))
            .write(const RoomsCompanion(syncStatus: Value('synced')));
      }
    }
  }

  Future<void> _pushItems(String companyId) async {
    final rows = await (_db.select(_db.affectedItems)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    for (final batch in _chunks(rows)) {
      await _client.from('affected_items').upsert([
        for (final r in batch)
          {
            'id': r.id,
            'company_id': companyId,
            'job_id': r.jobId,
            'name': r.name,
            'category': r.category,
            'condition': r.condition,
            'quantity': r.quantity,
            'room_name': r.roomName,
            'notes': r.notes,
            'recorded_by': r.recordedBy,
            'created_at': _iso(r.createdAt),
            'deleted_at': _iso(r.deletedAt),
          },
      ]);
      for (final r in batch) {
        await (_db.update(_db.affectedItems)
              ..where((t) => t.id.equals(r.id) & t.updatedAt.equals(r.updatedAt)))
            .write(const AffectedItemsCompanion(syncStatus: Value('synced')));
      }
    }
  }

  Future<void> _pushEquipment(String companyId) async {
    final rows = await (_db.select(_db.equipmentLogs)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    for (final batch in _chunks(rows)) {
      await _client.from('equipment_logs').upsert([
        for (final r in batch)
          {
            'id': r.id,
            'company_id': companyId,
            'job_id': r.jobId,
            'kind': r.kind,
            'label': r.label,
            'room_name': r.roomName,
            'notes': r.notes,
            'placed_at': _iso(r.placedAt),
            'placed_by': r.placedBy,
            'removed_at': _iso(r.removedAt),
            'removed_by': r.removedBy,
            'created_at': _iso(r.createdAt),
            'deleted_at': _iso(r.deletedAt),
          },
      ]);
      for (final r in batch) {
        await (_db.update(_db.equipmentLogs)
              ..where((t) => t.id.equals(r.id) & t.updatedAt.equals(r.updatedAt)))
            .write(const EquipmentLogsCompanion(syncStatus: Value('synced')));
      }
    }
  }

  Future<void> _pushMoisture(String companyId) async {
    final rows = await (_db.select(_db.moistureReadings)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    for (final batch in _chunks(rows)) {
      await _client.from('moisture_readings').upsert([
        for (final r in batch)
          {
            'id': r.id,
            'company_id': companyId,
            'job_id': r.jobId,
            'room_name': r.roomName,
            'spot': r.spot,
            'material': r.material,
            'value': r.value,
            'unit': r.unit,
            'dry_target': r.dryTarget,
            'notes': r.notes,
            'taken_at': _iso(r.takenAt),
            'taken_by': r.takenBy,
            'weather_temp_c': r.weatherTempC,
            'weather_humidity': r.weatherHumidity,
            'weather_dew_point_c': r.weatherDewPointC,
            'weather_at': _iso(r.weatherAt),
            'created_at': _iso(r.createdAt),
            'deleted_at': _iso(r.deletedAt),
          },
      ]);
      for (final r in batch) {
        await (_db.update(_db.moistureReadings)
              ..where((t) => t.id.equals(r.id) & t.updatedAt.equals(r.updatedAt)))
            .write(const MoistureReadingsCompanion(syncStatus: Value('synced')));
      }
    }
  }

  Future<void> _applyMoisture(List<Map<String, dynamic>> rows) async {
    double? number(Object? v) => (v as num?)?.toDouble();
    for (final m in rows) {
      final id = m['id'] as String;
      final local = await (_db.select(_db.moistureReadings)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (local != null && local.syncStatus != 'synced') continue;
      await _db.into(_db.moistureReadings).insertOnConflictUpdate(
            MoistureReadingsCompanion(
              id: Value(id),
              jobId: Value(m['job_id'] as String),
              roomName: Value(m['room_name'] as String?),
              spot: Value(m['spot'] as String?),
              material: Value(m['material'] as String?),
              value: Value(number(m['value'])!),
              unit: Value(m['unit'] as String),
              dryTarget: Value(number(m['dry_target'])),
              notes: Value(m['notes'] as String?),
              takenAt: Value(_dt(m['taken_at'])!),
              takenBy: Value(m['taken_by'] as String?),
              weatherTempC: Value(number(m['weather_temp_c'])),
              weatherHumidity: Value(number(m['weather_humidity'])),
              weatherDewPointC: Value(number(m['weather_dew_point_c'])),
              weatherAt: Value(_dt(m['weather_at'])),
              createdAt: Value(_dt(m['created_at']) ?? DateTime.now()),
              updatedAt: Value(_dt(m['updated_at']) ?? DateTime.now()),
              deletedAt: Value(_dt(m['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  Future<void> _pushSignatures(String companyId) async {
    final rows = await (_db.select(_db.signatures)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    for (final batch in _chunks(rows)) {
      await _client.from('signatures').upsert([
        for (final r in batch)
          {
            'id': r.id,
            'company_id': companyId,
            'job_id': r.jobId,
            'kind': r.kind,
            'title': r.title,
            'body': r.body,
            'signer_name': r.signerName,
            'strokes': r.strokes,
            'witnessed_by': r.witnessedBy,
            'signed_at': _iso(r.signedAt),
            'created_at': _iso(r.createdAt),
            'deleted_at': _iso(r.deletedAt),
          },
      ]);
      for (final r in batch) {
        await (_db.update(_db.signatures)
              ..where((t) => t.id.equals(r.id) & t.updatedAt.equals(r.updatedAt)))
            .write(const SignaturesCompanion(syncStatus: Value('synced')));
      }
    }
  }

  Future<void> _applyEquipment(List<Map<String, dynamic>> rows) async {
    for (final m in rows) {
      final id = m['id'] as String;
      final local = await (_db.select(_db.equipmentLogs)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (local != null && local.syncStatus != 'synced') continue;
      await _db.into(_db.equipmentLogs).insertOnConflictUpdate(
            EquipmentLogsCompanion(
              id: Value(id),
              jobId: Value(m['job_id'] as String),
              kind: Value(m['kind'] as String),
              label: Value(m['label'] as String?),
              roomName: Value(m['room_name'] as String?),
              notes: Value(m['notes'] as String?),
              placedAt: Value(_dt(m['placed_at'])!),
              placedBy: Value(m['placed_by'] as String?),
              removedAt: Value(_dt(m['removed_at'])),
              removedBy: Value(m['removed_by'] as String?),
              createdAt: Value(_dt(m['created_at']) ?? DateTime.now()),
              updatedAt: Value(_dt(m['updated_at']) ?? DateTime.now()),
              deletedAt: Value(_dt(m['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  Future<void> _applySignatures(List<Map<String, dynamic>> rows) async {
    for (final m in rows) {
      final id = m['id'] as String;
      final local = await (_db.select(_db.signatures)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (local != null && local.syncStatus != 'synced') continue;
      await _db.into(_db.signatures).insertOnConflictUpdate(
            SignaturesCompanion(
              id: Value(id),
              jobId: Value(m['job_id'] as String),
              kind: Value(m['kind'] as String),
              title: Value(m['title'] as String),
              body: Value(m['body'] as String),
              signerName: Value(m['signer_name'] as String),
              strokes: Value(m['strokes'] as String),
              witnessedBy: Value(m['witnessed_by'] as String?),
              signedAt: Value(_dt(m['signed_at'])!),
              createdAt: Value(_dt(m['created_at']) ?? DateTime.now()),
              updatedAt: Value(_dt(m['updated_at']) ?? DateTime.now()),
              deletedAt: Value(_dt(m['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  Future<void> _pushSelections(String companyId) async {
    final rows = await (_db.select(_db.customerSelections)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    for (final batch in _chunks(rows)) {
      await _client.from('customer_selections').upsert([
        for (final r in batch)
          {
            'id': r.id,
            'company_id': companyId,
            'job_id': r.jobId,
            'kind': r.kind,
            'room_name': r.roomName,
            'product': r.product,
            'brand': r.brand,
            'color_name': r.colorName,
            'color_code': r.colorCode,
            'finish': r.finish,
            'quantity': r.quantity,
            'notes': r.notes,
            'recorded_by': r.recordedBy,
            'created_at': _iso(r.createdAt),
            'deleted_at': _iso(r.deletedAt),
          },
      ]);
      for (final r in batch) {
        await (_db.update(_db.customerSelections)
              ..where((t) => t.id.equals(r.id) & t.updatedAt.equals(r.updatedAt)))
            .write(
                const CustomerSelectionsCompanion(syncStatus: Value('synced')));
      }
    }
  }

  Future<void> _pushCrew(String companyId) async {
    final rows = await (_db.select(_db.jobAssignments)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    for (final batch in _chunks(rows)) {
      await _client.from('job_assignments').upsert([
        for (final r in batch)
          {
            'id': r.id,
            'company_id': companyId,
            'job_id': r.jobId,
            'user_id': r.userId,
            'display_name': r.displayName,
            'created_at': _iso(r.createdAt),
            'deleted_at': _iso(r.deletedAt),
          },
      ]);
      for (final r in batch) {
        await (_db.update(_db.jobAssignments)
              ..where((t) => t.id.equals(r.id) & t.updatedAt.equals(r.updatedAt)))
            .write(const JobAssignmentsCompanion(syncStatus: Value('synced')));
      }
    }
  }

  Future<void> _pushChecklist(String companyId, bool canManage) async {
    final rows = await (_db.select(_db.checklistItems)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();

    Map<String, dynamic> json(ChecklistItem r) => {
          'id': r.id,
          'company_id': companyId,
          'job_id': r.jobId,
          'template_key': r.templateKey,
          'title': r.title,
          'section': r.section,
          'proof': r.proof,
          'note': r.note,
          'sort_order': r.sortOrder,
          'is_critical': r.isCritical,
          'requires_photo': r.requiresPhoto,
          'completed_at': _iso(r.completedAt),
          'completed_by': r.completedBy,
          'proof_photo_id': r.proofPhotoId,
          'created_at': _iso(r.createdAt),
          'deleted_at': _iso(r.deletedAt),
        };

    Future<void> markSynced(ChecklistItem r) =>
        (_db.update(_db.checklistItems)
              ..where((t) => t.id.equals(r.id) & t.updatedAt.equals(r.updatedAt)))
            .write(const ChecklistItemsCompanion(syncStatus: Value('synced')));

    if (canManage) {
      for (final batch in _chunks(rows)) {
        await _client
            .from('checklist_items')
            .upsert([for (final r in batch) json(r)]);
        for (final r in batch) {
          await markSynced(r);
        }
      }
    } else {
      // Employees may tick items off but may not create them, so they send
      // changes to existing rows only.
      for (final r in rows) {
        final body = json(r)
          ..remove('id')
          ..remove('company_id')
          ..remove('created_at');
        await _client.from('checklist_items').update(body).eq('id', r.id);
        await markSynced(r);
      }
    }
  }

  Future<void> _pushPhotos(String companyId) async {
    final rows = await (_db.select(_db.photos)
          ..where((t) => t.syncStatus.isNotValue('synced')))
        .get();
    Object? firstError;

    for (final r in rows) {
      try {
        var remotePath = r.remotePath;

        // 1. Upload the picture itself, once.
        if (remotePath == null) {
          final file = await existingPhotoFile(r);
          if (file == null) {
            throw Exception('Photo file is missing on this device.');
          }
          final ext = p.extension(r.localPath).toLowerCase();
          final e = ext.isEmpty ? '.jpg' : ext;
          remotePath = '$companyId/${r.jobId}/${r.id}$e';
          try {
            await _client.storage.from(photoBucket).upload(
                  remotePath,
                  file,
                  fileOptions: sb.FileOptions(contentType: _mime(e)),
                );
          } on sb.StorageException catch (err) {
            // Already uploaded by an earlier attempt that did not finish.
            if (err.statusCode != '409') rethrow;
          }
          await (_db.update(_db.photos)..where((t) => t.id.equals(r.id))).write(
            PhotosCompanion(
              remotePath: Value(remotePath),
              uploadStatus: const Value('uploaded'),
            ),
          );
        }

        // 2. Send the photo's record.
        final body = {
          'id': r.id,
          'company_id': companyId,
          'job_id': r.jobId,
          'room_id': r.roomId,
          'category': r.category,
          'caption': r.caption,
          'remote_path': remotePath,
          'taken_at': _iso(r.takenAt),
          'latitude': r.latitude,
          'longitude': r.longitude,
          'taken_by': r.takenBy,
          'room_name': r.roomName,
          'item_id': r.itemId,
          'created_at': _iso(r.createdAt),
          'deleted_at': _iso(r.deletedAt),
        };
        await _client.from('photos').upsert(body);
        await (_db.update(_db.photos)
              ..where((t) => t.id.equals(r.id) & t.updatedAt.equals(r.updatedAt)))
            .write(const PhotosCompanion(syncStatus: Value('synced')));
      } catch (e) {
        firstError ??= e;
        await (_db.update(_db.photos)..where((t) => t.id.equals(r.id)))
            .write(const PhotosCompanion(uploadStatus: Value('failed')));
      }
    }
    if (firstError != null) throw firstError;
  }

  // ------------------------------------------------------------------ pull

  Future<void> _pull(String companyId) async {
    await _pullTable('jobs', companyId, _applyJobs);
    await _pullTable('rooms', companyId, _applyRooms);
    await _pullTable('affected_items', companyId, _applyItems);
    await _pullTable('customer_selections', companyId, _applySelections);
    await _pullTable('photos', companyId, _applyPhotos);
    await _pullTable('equipment_logs', companyId, _applyEquipment);
    await _pullTable('signatures', companyId, _applySignatures);
    await _pullTable('moisture_readings', companyId, _applyMoisture);
    await _pullTable('job_assignments', companyId, _applyCrew);
    await _pullTable('checklist_items', companyId, _applyChecklist);
  }

  Future<void> _pullTable(
    String table,
    String companyId,
    Future<void> Function(List<Map<String, dynamic>> rows) apply,
  ) async {
    final key = syncCursorKey(table, companyId);
    final saved = await _store.read(key: key);
    _firstDownload = saved == null;
    var cursor = saved ?? '1970-01-01T00:00:00.000Z';

    while (true) {
      final rows = await _client
          .from(table)
          .select()
          .gte('updated_at', cursor)
          .order('updated_at')
          .order('id')
          .limit(_pageSize);
      if (rows.isEmpty) break;

      await _db.transaction(() => apply(rows));

      final newest = DateTime.parse(rows.last['updated_at'] as String)
          .toUtc()
          .toIso8601String();
      final advanced = DateTime.parse(newest).isAfter(DateTime.parse(cursor));
      cursor = newest;
      await _store.write(key: key, value: cursor);
      if (rows.length < _pageSize || !advanced) break;
    }
  }

  Future<void> _applyJobs(List<Map<String, dynamic>> rows) async {
    for (final m in rows) {
      final id = m['id'] as String;
      final local = await (_db.select(_db.jobs)..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (local != null && local.syncStatus != 'synced') continue;
      if (local == null && !_firstDownload && m['deleted_at'] == null) {
        _news.newJobIds.add(id);
      }
      await _db.into(_db.jobs).insertOnConflictUpdate(
            JobsCompanion(
              id: Value(id),
              claimNumber: Value(m['claim_number'] as String?),
              clientName: Value(m['client_name'] as String),
              clientPhone: Value(m['client_phone'] as String?),
              propertyAddress: Value(m['property_address'] as String),
              lossType: Value(m['loss_type'] as String),
              jobCategory: Value(m['job_category'] as String),
              priority: Value(m['priority'] as String),
              status: Value(m['status'] as String),
              startAt: Value(_dt(m['start_at'])),
              endAt: Value(_dt(m['end_at'])),
              branch: Value(m['branch'] as String?),
              insuranceCarrier: Value(m['insurance_carrier'] as String?),
              adjusterName: Value(m['adjuster_name'] as String?),
              crewLeadId: Value(m['crew_lead_id'] as String?),
              notes: Value(m['notes'] as String?),
              addressesJson: Value(m['addresses_json'] as String?),
              weatherTempC: Value((m['weather_temp_c'] as num?)?.toDouble()),
              weatherHumidity:
                  Value((m['weather_humidity'] as num?)?.toDouble()),
              weatherDewPointC:
                  Value((m['weather_dew_point_c'] as num?)?.toDouble()),
              weatherAt: Value(_dt(m['weather_at'])),
              weatherPlace: Value(m['weather_place'] as String?),
              consentName: Value(m['consent_name'] as String?),
              consentBy: Value(m['consent_by'] as String?),
              consentAt: Value(_dt(m['consent_at'])),
              createdAt: Value(_dt(m['created_at']) ?? DateTime.now()),
              updatedAt: Value(_dt(m['updated_at']) ?? DateTime.now()),
              deletedAt: Value(_dt(m['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  Future<void> _applyRooms(List<Map<String, dynamic>> rows) async {
    for (final m in rows) {
      final id = m['id'] as String;
      final local = await (_db.select(_db.rooms)..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (local != null && local.syncStatus != 'synced') continue;
      await _db.into(_db.rooms).insertOnConflictUpdate(
            RoomsCompanion(
              id: Value(id),
              jobId: Value(m['job_id'] as String),
              name: Value(m['name'] as String),
              lengthFt: Value((m['length_ft'] as num?)?.toDouble()),
              widthFt: Value((m['width_ft'] as num?)?.toDouble()),
              heightFt: Value((m['height_ft'] as num?)?.toDouble() ?? 8.0),
              doorCount: Value((m['door_count'] as num?)?.toInt() ?? 0),
              windowCount: Value((m['window_count'] as num?)?.toInt() ?? 0),
              cutHeightFt: Value((m['cut_height_ft'] as num?)?.toDouble()),
              scanSource: Value((m['scan_source'] as String?) ?? 'manual'),
              floorAreaSqFt: Value((m['floor_area_sqft'] as num?)?.toDouble()),
              wallAreaSqFt: Value((m['wall_area_sqft'] as num?)?.toDouble()),
              perimeterFt: Value((m['perimeter_ft'] as num?)?.toDouble()),
              planJson: Value(m['plan_json'] as String?),
              notes: Value(m['notes'] as String?),
              createdAt: Value(_dt(m['created_at']) ?? DateTime.now()),
              updatedAt: Value(_dt(m['updated_at']) ?? DateTime.now()),
              deletedAt: Value(_dt(m['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  Future<void> _applyPhotos(List<Map<String, dynamic>> rows) async {
    for (final m in rows) {
      final id = m['id'] as String;
      final local = await (_db.select(_db.photos)..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (local != null && local.syncStatus != 'synced') continue;
      await _db.into(_db.photos).insertOnConflictUpdate(
            PhotosCompanion(
              id: Value(id),
              jobId: Value(m['job_id'] as String),
              roomId: Value(m['room_id'] as String?),
              category: Value(m['category'] as String),
              caption: Value(m['caption'] as String?),
              // The file is downloaded the first time someone opens the photo.
              localPath: Value(local?.localPath ?? ''),
              remotePath: Value(m['remote_path'] as String?),
              takenAt: Value(_dt(m['taken_at']) ?? DateTime.now()),
              latitude: Value((m['latitude'] as num?)?.toDouble()),
              longitude: Value((m['longitude'] as num?)?.toDouble()),
              uploadStatus: const Value('uploaded'),
              takenBy: Value(m['taken_by'] as String?),
              itemId: Value(m['item_id'] as String?),
              roomName: Value(m['room_name'] as String?),
              createdAt: Value(_dt(m['created_at']) ?? DateTime.now()),
              updatedAt: Value(_dt(m['updated_at']) ?? DateTime.now()),
              deletedAt: Value(_dt(m['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  Future<void> _applyItems(List<Map<String, dynamic>> rows) async {
    for (final m in rows) {
      final id = m['id'] as String;
      final local = await (_db.select(_db.affectedItems)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (local != null && local.syncStatus != 'synced') continue;
      await _db.into(_db.affectedItems).insertOnConflictUpdate(
            AffectedItemsCompanion(
              id: Value(id),
              jobId: Value(m['job_id'] as String),
              name: Value(m['name'] as String),
              category: Value(m['category'] as String),
              condition: Value(m['condition'] as String),
              quantity: Value((m['quantity'] as num?)?.toInt() ?? 1),
              roomName: Value(m['room_name'] as String?),
              notes: Value(m['notes'] as String?),
              recordedBy: Value(m['recorded_by'] as String?),
              createdAt: Value(_dt(m['created_at']) ?? DateTime.now()),
              updatedAt: Value(_dt(m['updated_at']) ?? DateTime.now()),
              deletedAt: Value(_dt(m['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  Future<void> _applySelections(List<Map<String, dynamic>> rows) async {
    for (final m in rows) {
      final id = m['id'] as String;
      final local = await (_db.select(_db.customerSelections)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (local != null && local.syncStatus != 'synced') continue;
      await _db.into(_db.customerSelections).insertOnConflictUpdate(
            CustomerSelectionsCompanion(
              id: Value(id),
              jobId: Value(m['job_id'] as String),
              kind: Value(m['kind'] as String),
              roomName: Value(m['room_name'] as String?),
              product: Value(m['product'] as String?),
              brand: Value(m['brand'] as String?),
              colorName: Value(m['color_name'] as String?),
              colorCode: Value(m['color_code'] as String?),
              finish: Value(m['finish'] as String?),
              quantity: Value(m['quantity'] as String?),
              notes: Value(m['notes'] as String?),
              recordedBy: Value(m['recorded_by'] as String?),
              createdAt: Value(_dt(m['created_at']) ?? DateTime.now()),
              updatedAt: Value(_dt(m['updated_at']) ?? DateTime.now()),
              deletedAt: Value(_dt(m['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  Future<void> _applyCrew(List<Map<String, dynamic>> rows) async {
    for (final m in rows) {
      final id = m['id'] as String;
      final local = await (_db.select(_db.jobAssignments)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (local != null && local.syncStatus != 'synced') continue;
      if (local == null && !_firstDownload && m['deleted_at'] == null) {
        _news.assignments.add((
          jobId: m['job_id'] as String,
          userId: m['user_id'] as String,
        ));
      }
      await _db.into(_db.jobAssignments).insertOnConflictUpdate(
            JobAssignmentsCompanion(
              id: Value(id),
              jobId: Value(m['job_id'] as String),
              userId: Value(m['user_id'] as String),
              displayName: Value(m['display_name'] as String),
              createdAt: Value(_dt(m['created_at']) ?? DateTime.now()),
              updatedAt: Value(_dt(m['updated_at']) ?? DateTime.now()),
              deletedAt: Value(_dt(m['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  Future<void> _applyChecklist(List<Map<String, dynamic>> rows) async {
    for (final m in rows) {
      final id = m['id'] as String;
      final local = await (_db.select(_db.checklistItems)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (local != null && local.syncStatus != 'synced') continue;
      await _db.into(_db.checklistItems).insertOnConflictUpdate(
            ChecklistItemsCompanion(
              id: Value(id),
              jobId: Value(m['job_id'] as String),
              templateKey: Value(m['template_key'] as String),
              title: Value(m['title'] as String),
              section: Value((m['section'] as String?) ?? ''),
              proof: Value((m['proof'] as String?) ?? 'none'),
              note: Value(m['note'] as String?),
              sortOrder: Value((m['sort_order'] as num?)?.toInt() ?? 0),
              isCritical: Value(m['is_critical'] == true),
              requiresPhoto: Value(m['requires_photo'] == true),
              completedAt: Value(_dt(m['completed_at'])),
              completedBy: Value(m['completed_by'] as String?),
              proofPhotoId: Value(m['proof_photo_id'] as String?),
              createdAt: Value(_dt(m['created_at']) ?? DateTime.now()),
              updatedAt: Value(_dt(m['updated_at']) ?? DateTime.now()),
              deletedAt: Value(_dt(m['deleted_at'])),
              syncStatus: const Value('synced'),
            ),
          );
    }
  }

  // --------------------------------------------------------------- helpers

  static String? _iso(DateTime? d) => d?.toUtc().toIso8601String();

  static DateTime? _dt(Object? v) =>
      v == null ? null : DateTime.parse(v as String).toLocal();

  static Iterable<List<T>> _chunks<T>(List<T> list) sync* {
    for (var i = 0; i < list.length; i += _batchSize) {
      yield list.sublist(
        i,
        i + _batchSize > list.length ? list.length : i + _batchSize,
      );
    }
  }

  static String _mime(String ext) => switch (ext) {
        '.png' => 'image/png',
        '.heic' => 'image/heic',
        '.webp' => 'image/webp',
        _ => 'image/jpeg',
      };
}

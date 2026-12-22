import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import 'room_geometry.dart';

final roomRepositoryProvider = Provider<RoomRepository>(
  (ref) => RoomRepository(ref.watch(databaseProvider)),
);

/// Rooms on one job, oldest first.
final jobRoomsProvider = StreamProvider.family<List<Room>, String>((ref, jobId) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.rooms)
    ..where((r) => r.jobId.equals(jobId) & r.deletedAt.isNull())
    ..orderBy([(r) => OrderingTerm.asc(r.createdAt)]);
  return query.watch();
});

final roomProvider = StreamProvider.family<Room?, String>((ref, id) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.rooms)..where((r) => r.id.equals(id)))
      .watchSingleOrNull()
      .map((r) => (r == null || r.deletedAt != null) ? null : r);
});

/// Number of rooms per job.
final roomCountsProvider = StreamProvider<Map<String, int>>((ref) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.rooms)..where((r) => r.deletedAt.isNull());
  return query.watch().map((rows) {
    final out = <String, int>{};
    for (final r in rows) {
      out[r.jobId] = (out[r.jobId] ?? 0) + 1;
    }
    return out;
  });
});

class RoomRepository {
  RoomRepository(this._db);
  final AppDatabase _db;

  /// Saves a LiDAR scan. [plan] can be null if the scan couldn't be turned into
  /// a plan; the scan files are still kept.
  Future<String> addScanned({
    required String jobId,
    required String name,
    required RoomPlanModel? plan,
    String? jsonPath,
    String? usdzPath,
  }) async {
    final id = const Uuid().v4();
    final savedJson = await _keep(jobId, id, jsonPath, '.json');
    final savedUsdz = await _keep(jobId, id, usdzPath, '.usdz');
    final ext = plan?.extents;

    await _db.into(_db.rooms).insert(
          RoomsCompanion.insert(
            id: id,
            jobId: jobId,
            name: name,
            lengthFt: Value(ext?.length),
            widthFt: Value(ext?.width),
            heightFt: Value(plan?.heightFt ?? 8.0),
            doorCount: Value(
                plan?.openings.where((o) => o.type == 'door').length ?? 0),
            windowCount: Value(
                plan?.openings.where((o) => o.type == 'window').length ?? 0),
            scanSource: const Value('lidar'),
            scanDataPath: Value(savedJson),
            usdzPath: Value(savedUsdz),
            floorAreaSqFt: Value(plan?.floorAreaSqFt),
            wallAreaSqFt: Value(plan == null
                ? null
                : RoomQuantities.from(plan).netWallSf),
            perimeterFt: Value(plan?.perimeterFt),
            planJson: Value(plan?.toJsonString()),
          ),
        );
    return id;
  }

  Future<String> addManual({
    required String jobId,
    required String name,
    required double lengthFt,
    required double widthFt,
    required double heightFt,
    int doors = 0,
    int windows = 0,
  }) async {
    final id = const Uuid().v4();
    final plan = RoomPlanModel.rectangle(
      lengthFt: lengthFt,
      widthFt: widthFt,
      heightFt: heightFt,
    );
    final q = RoomQuantities.from(plan, doorCount: doors, windowCount: windows);
    await _db.into(_db.rooms).insert(
          RoomsCompanion.insert(
            id: id,
            jobId: jobId,
            name: name,
            lengthFt: Value(lengthFt),
            widthFt: Value(widthFt),
            heightFt: Value(heightFt),
            doorCount: Value(doors),
            windowCount: Value(windows),
            scanSource: const Value('manual'),
            floorAreaSqFt: Value(q.floorSf),
            wallAreaSqFt: Value(q.netWallSf),
            perimeterFt: Value(q.perimeterLf),
            planJson: Value(plan.toJsonString()),
          ),
        );
    return id;
  }

  Future<void> update(
    String id, {
    required String name,
    double? cutHeightFt,
  }) async {
    await (_db.update(_db.rooms)..where((r) => r.id.equals(id))).write(
      RoomsCompanion(
        name: Value(name),
        cutHeightFt: Value(cutHeightFt),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }

  /// Replaces the room's notes. Blank clears them.
  Future<void> setNotes(String id, String notes) async {
    final text = notes.trim();
    await (_db.update(_db.rooms)..where((r) => r.id.equals(id))).write(
      RoomsCompanion(
        notes: Value(text.isEmpty ? null : text),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }

  /// Adds a voice note under whatever is already there.
  Future<void> appendNotes(String id, String text) async {
    if (text.trim().isEmpty) return;
    await _db.transaction(() async {
      final room = await (_db.select(_db.rooms)..where((r) => r.id.equals(id)))
          .getSingle();
      final before = room.notes?.trim() ?? '';
      await setNotes(id, before.isEmpty ? text : '$before\n${text.trim()}');
    });
  }

  Future<void> softDelete(String id) async {
    await (_db.update(_db.rooms)..where((r) => r.id.equals(id))).write(
      RoomsCompanion(
        deletedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }

  /// Copies a scan file out of the temporary folder into the app's storage.
  Future<String?> _keep(String jobId, String id, String? src, String ext) async {
    if (src == null || src.isEmpty) return null;
    final file = File(src);
    if (!await file.exists()) return null;
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(docs.path, 'scans', jobId));
    await dir.create(recursive: true);
    final dest = p.join(dir.path, '$id$ext');
    await file.copy(dest);
    return dest;
  }
}

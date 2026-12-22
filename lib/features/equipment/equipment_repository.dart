import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';

/// One and many, for "1 air mover" and "3 air movers".
const Map<String, ({String one, String many})> equipmentKinds = {
  'air_mover': (one: 'Air mover', many: 'Air movers'),
  'dehumidifier': (one: 'Dehumidifier', many: 'Dehumidifiers'),
  'air_scrubber': (one: 'Air scrubber', many: 'Air scrubbers'),
  'heater': (one: 'Heater', many: 'Heaters'),
  'injectidry': (one: 'Wall drying system', many: 'Wall drying systems'),
  'floor_mat': (one: 'Floor drying mat', many: 'Floor drying mats'),
  'hydroxyl': (one: 'Hydroxyl generator', many: 'Hydroxyl generators'),
  'ozone': (one: 'Ozone generator', many: 'Ozone generators'),
  'containment': (one: 'Containment pole set', many: 'Containment pole sets'),
  'other': (one: 'Other', many: 'Other'),
};

String equipmentLabel(String kind, [int count = 1]) {
  final k = equipmentKinds[kind];
  if (k == null) return kind;
  return count == 1 ? k.one : k.many;
}

/// Days on site: every started 24 hours counts as one, from when it was placed.
int equipmentDays(EquipmentLog e, DateTime now) {
  final minutes = (e.removedAt ?? now).difference(e.placedAt).inMinutes;
  if (minutes <= 0) return 1;
  return (minutes / (24 * 60)).ceil();
}

/// Total units and days for each kind, in the order of [equipmentKinds].
List<({String kind, int units, int days})> equipmentTotals(
  List<EquipmentLog> all,
  DateTime now,
) {
  final units = <String, int>{};
  final days = <String, int>{};
  for (final e in all) {
    units[e.kind] = (units[e.kind] ?? 0) + 1;
    days[e.kind] = (days[e.kind] ?? 0) + equipmentDays(e, now);
  }
  final order = [
    ...equipmentKinds.keys.where(units.containsKey),
    ...units.keys.where((k) => !equipmentKinds.containsKey(k)),
  ];
  return [
    for (final k in order) (kind: k, units: units[k]!, days: days[k]!),
  ];
}

final equipmentRepositoryProvider = Provider<EquipmentRepository>(
  (ref) => EquipmentRepository(ref.watch(databaseProvider)),
);

/// Everything ever placed on one job, oldest first.
final jobEquipmentProvider =
    StreamProvider.family<List<EquipmentLog>, String>((ref, jobId) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.equipmentLogs)
    ..where((e) => e.jobId.equals(jobId) & e.deletedAt.isNull())
    ..orderBy([(e) => OrderingTerm.asc(e.placedAt)]);
  return query.watch();
});

/// Everything still on site, on any job, oldest first.
final equipmentOutProvider = StreamProvider<List<EquipmentLog>>((ref) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.equipmentLogs)
    ..where((e) => e.deletedAt.isNull() & e.removedAt.isNull())
    ..orderBy([(e) => OrderingTerm.asc(e.placedAt)]);
  return query.watch();
});

class EquipmentRepository {
  EquipmentRepository(this._db);
  final AppDatabase _db;

  /// Adds [count] units, each with its own row so they can leave separately.
  Future<void> add({
    required String jobId,
    required String kind,
    required int count,
    required DateTime placedAt,
    String? label,
    String? roomName,
    String? notes,
    String? placedBy,
  }) =>
      _db.transaction(() async {
        for (var i = 0; i < count; i++) {
          await _db.into(_db.equipmentLogs).insert(
                EquipmentLogsCompanion.insert(
                  id: const Uuid().v4(),
                  jobId: jobId,
                  kind: kind,
                  placedAt: placedAt,
                  label: Value(label),
                  roomName: Value(roomName),
                  notes: Value(notes),
                  placedBy: Value(placedBy),
                ),
              );
        }
      });

  Future<void> update(
    String id, {
    required String kind,
    required DateTime placedAt,
    required DateTime? removedAt,
    String? label,
    String? roomName,
    String? notes,
  }) =>
      _write(
        [id],
        EquipmentLogsCompanion(
          kind: Value(kind),
          label: Value(label),
          roomName: Value(roomName),
          notes: Value(notes),
          placedAt: Value(placedAt),
          removedAt: Value(removedAt),
        ),
      );

  Future<void> pickUp(List<String> ids, {String? by}) => _write(
        ids,
        EquipmentLogsCompanion(
          removedAt: Value(DateTime.now()),
          removedBy: Value(by),
        ),
      );

  Future<void> softDelete(String id) =>
      _write([id], EquipmentLogsCompanion(deletedAt: Value(DateTime.now())));

  Future<void> _write(List<String> ids, EquipmentLogsCompanion changes) async {
    await (_db.update(_db.equipmentLogs)..where((e) => e.id.isIn(ids))).write(
      changes.copyWith(
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }
}

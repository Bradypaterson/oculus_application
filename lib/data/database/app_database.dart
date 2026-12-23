import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Jobs,
  Rooms,
  Photos,
  ChecklistItems,
  SyncQueue,
  JobAssignments,
  AffectedItems,
  CustomerSelections,
  TimeEntries,
  EquipmentLogs,
  Signatures,
  MoistureReadings,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'oculus'));

  /// 1 = first schema
  /// 2 = jobs got startAt / endAt and new status values
  /// 3 = job category + work type, richer checklist items
  /// 4 = job notes, photo takenBy
  /// 5 = crew assignments (job_assignments table)
  /// 6 = photo room name
  /// 7 = room scan columns (areas, plan, usdz)
  /// 8 = labeled addresses + weather on jobs, affected items, selections
  /// 9 = homeowner consent on jobs, room notes
  /// 10 = check in / check out
  /// 11 = equipment, signatures, job on check-ins
  /// 12 = moisture readings
  @override
  int get schemaVersion => 12;

  /// Removes every row from every table. Used when a different company signs
  /// in on this device. Children first, because of foreign keys.
  Future<void> wipeAll() async {
    await transaction(() async {
      await delete(timeEntries).go();
      await delete(equipmentLogs).go();
      await delete(signatures).go();
      await delete(moistureReadings).go();
      await delete(checklistItems).go();
      await delete(photos).go();
      await delete(affectedItems).go();
      await delete(customerSelections).go();
      await delete(jobAssignments).go();
      await delete(rooms).go();
      await delete(jobs).go();
      await delete(syncQueue).go();
    });
  }

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(jobs, jobs.startAt);
            await m.addColumn(jobs, jobs.endAt);
            await customStatement(
              "UPDATE jobs SET status = 'not_started' "
              "WHERE status NOT IN ('not_started', 'pending', 'completed')",
            );
          }
          if (from < 3) {
            await m.addColumn(jobs, jobs.jobCategory);
            await m.addColumn(checklistItems, checklistItems.section);
            await m.addColumn(checklistItems, checklistItems.proof);
            await m.addColumn(checklistItems, checklistItems.note);
            // Old loss types become work types.
            await customStatement(
              "UPDATE jobs SET loss_type = 'restoration' "
              "WHERE loss_type IN ('water', 'fire', 'mold')",
            );
            await customStatement(
              "UPDATE jobs SET loss_type = 'build' WHERE loss_type = 'rebuild'",
            );
          }
          if (from < 4) {
            await m.addColumn(jobs, jobs.notes);
            await m.addColumn(photos, photos.takenBy);
          }
          if (from < 5) {
            await m.createTable(jobAssignments);
          }
          if (from < 6) {
            await m.addColumn(photos, photos.roomName);
          }
          if (from < 7) {
            await m.addColumn(rooms, rooms.usdzPath);
            await m.addColumn(rooms, rooms.floorAreaSqFt);
            await m.addColumn(rooms, rooms.wallAreaSqFt);
            await m.addColumn(rooms, rooms.perimeterFt);
            await m.addColumn(rooms, rooms.planJson);
          }
          if (from < 8) {
            await m.addColumn(jobs, jobs.addressesJson);
            await m.addColumn(jobs, jobs.weatherTempC);
            await m.addColumn(jobs, jobs.weatherHumidity);
            await m.addColumn(jobs, jobs.weatherDewPointC);
            await m.addColumn(jobs, jobs.weatherAt);
            await m.addColumn(jobs, jobs.weatherPlace);
            await m.addColumn(photos, photos.itemId);
            await m.createTable(affectedItems);
            await m.createTable(customerSelections);
          }
          if (from < 9) {
            await m.addColumn(jobs, jobs.consentName);
            await m.addColumn(jobs, jobs.consentBy);
            await m.addColumn(jobs, jobs.consentAt);
            await m.addColumn(rooms, rooms.notes);
          }
          if (from < 10) {
            await m.createTable(timeEntries);
          }
          if (from < 11) {
            // Older than 10: the table was just made above, job column included.
            if (from >= 10) await m.addColumn(timeEntries, timeEntries.jobId);
            await m.createTable(equipmentLogs);
            await m.createTable(signatures);
          }
          if (from < 12) {
            await m.createTable(moistureReadings);
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}

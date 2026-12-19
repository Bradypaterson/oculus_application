import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Jobs, Rooms, Photos, ChecklistItems, SyncQueue])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'oculus'));

  /// 1 = first schema
  /// 2 = jobs got startAt / endAt and new status values
  /// 3 = job category + work type, richer checklist items
  /// 4 = job notes, photo takenBy
  @override
  int get schemaVersion => 4;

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
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}

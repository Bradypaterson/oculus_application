import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

/// One shared database for the whole app.
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// Live list of jobs (excludes soft-deleted rows). Updates automatically
/// whenever the table changes.
final jobsProvider = StreamProvider<List<Job>>((ref) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.jobs)
    ..where((j) => j.deletedAt.isNull())
    ..orderBy([(j) => OrderingTerm.desc(j.createdAt)]);
  return query.watch();
});

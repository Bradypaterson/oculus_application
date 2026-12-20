import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../auth/auth_controller.dart';
import '../users/user_admin_repository.dart';

final crewRepositoryProvider = Provider<CrewRepository>(
  (ref) => CrewRepository(ref.watch(databaseProvider)),
);

/// Who is assigned to one job.
final jobCrewProvider =
    StreamProvider.family<List<JobAssignment>, String>((ref, jobId) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.jobAssignments)
    ..where((a) => a.jobId.equals(jobId) & a.deletedAt.isNull())
    ..orderBy([(a) => OrderingTerm.asc(a.displayName)]);
  return query.watch();
});

/// The ids of every job the signed-in person is assigned to.
final myJobIdsProvider = StreamProvider<Set<String>>((ref) {
  final me = ref.watch(authControllerProvider).user?.id;
  if (me == null) return Stream.value(<String>{});
  final db = ref.watch(databaseProvider);
  final query = db.select(db.jobAssignments)
    ..where((a) => a.userId.equals(me) & a.deletedAt.isNull());
  return query.watch().map((rows) => {for (final r in rows) r.jobId});
});

/// People in the signed-in user's company who can be put on a job.
/// Needs a connection to Supabase.
final assignableMembersProvider =
    FutureProvider.autoDispose<List<TeamMember>>((ref) async {
  final user = ref.watch(authControllerProvider).user;
  if (user == null) return const [];
  final all = await ref
      .read(userAdminRepositoryProvider)
      .listMembers(companyId: user.companyId);
  return all.where((m) => m.active && !m.isPlatformAdmin).toList();
});

class CrewRepository {
  CrewRepository(this._db);
  final AppDatabase _db;

  /// Makes the crew for [jobId] exactly [crew]. Removed people are
  /// soft-deleted so the change can sync later.
  Future<void> setCrew(
    String jobId,
    List<({String id, String name})> crew,
  ) async {
    await _db.transaction(() async {
      final existing = await (_db.select(_db.jobAssignments)
            ..where((a) => a.jobId.equals(jobId) & a.deletedAt.isNull()))
          .get();
      final wanted = {for (final c in crew) c.id};
      final have = {for (final e in existing) e.userId};

      for (final e in existing) {
        if (!wanted.contains(e.userId)) {
          await (_db.update(_db.jobAssignments)
                ..where((a) => a.id.equals(e.id)))
              .write(
            JobAssignmentsCompanion(
              deletedAt: Value(DateTime.now()),
              updatedAt: Value(DateTime.now()),
              syncStatus: const Value('pending'),
            ),
          );
        }
      }
      for (final c in crew) {
        if (have.contains(c.id)) continue;
        await _db.into(_db.jobAssignments).insert(
              JobAssignmentsCompanion.insert(
                id: const Uuid().v4(),
                jobId: jobId,
                userId: c.id,
                displayName: c.name,
              ),
            );
      }
      await (_db.update(_db.jobs)..where((j) => j.id.equals(jobId))).write(
        JobsCompanion(
          updatedAt: Value(DateTime.now()),
          syncStatus: const Value('pending'),
        ),
      );
    });
  }
}

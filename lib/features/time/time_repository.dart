import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../auth/auth_controller.dart';
import '../settings/preferences.dart';
import '../settings/settings_repository.dart';
import 'pay_period.dart';

final timeRepositoryProvider =
    Provider<TimeRepository>((ref) => TimeRepository(ref.watch(databaseProvider)));

/// How this company pays. The built-in defaults until settings are loaded.
final payScheduleProvider = Provider<PaySchedule>(
  (ref) => ref.watch(settingsProvider).value?.pay ?? PaySchedule(),
);

/// The signed-in person's own shifts, newest first.
final myShiftsProvider = StreamProvider<List<Shift>>((ref) {
  final me = ref.watch(authControllerProvider.select((s) => s.user?.id));
  if (me == null) return Stream.value(const []);
  final db = ref.watch(databaseProvider);
  final query = db.select(db.timeEntries)
    ..where((t) => t.userId.equals(me) & t.deletedAt.isNull())
    ..orderBy([(t) => OrderingTerm.desc(t.clockInAt)]);
  return query.watch().map((rows) => [
        for (final r in rows)
          Shift(
            id: r.id,
            userId: r.userId,
            start: r.clockInAt.toLocal(),
            end: r.clockOutAt?.toLocal(),
            endTyped: r.outTyped,
            jobId: r.jobId,
          ),
      ]);
});

/// The shift the signed-in person is on now, or null.
final openShiftProvider = Provider<AsyncValue<Shift?>>(
  (ref) => ref.watch(myShiftsProvider).whenData((all) {
    for (final s in all) {
      if (s.end == null) return s;
    }
    return null;
  }),
);

/// When to remind this person to check out. Null means no reminder.
final checkoutReminderProvider = Provider<AsyncValue<DateTime?>>((ref) {
  final on = ref.watch(preferencesProvider.select((p) => p.checkout));
  final minutes = ref.watch(payScheduleProvider).checkoutMinutes;
  return ref.watch(openShiftProvider).whenData((shift) {
    if (shift == null || !on) return null;
    final d = shift.start;
    final at = DateTime(d.year, d.month, d.day, 0, minutes);
    return at.isAfter(d) ? at : null;
  });
});

/// Checking in and out. Saved on the phone first, so it works without signal;
/// the sync sends it to the server.
class TimeRepository {
  TimeRepository(this._db);
  final AppDatabase _db;

  /// Does nothing if already checked in.
  Future<void> checkIn(String userId, {String? jobId}) => _db.transaction(() async {
        final open = await (_db.select(_db.timeEntries)
              ..where((t) =>
                  t.userId.equals(userId) &
                  t.deletedAt.isNull() &
                  t.clockOutAt.isNull())
              ..limit(1))
            .get();
        if (open.isNotEmpty) return;
        await _db.into(_db.timeEntries).insert(
              TimeEntriesCompanion.insert(
                id: const Uuid().v4(),
                userId: userId,
                clockInAt: DateTime.now(),
                jobId: Value(jobId),
              ),
            );
      });

  /// Ends the shift and starts one on another job at the same moment.
  Future<void> switchJob(String userId, String shiftId, String? jobId) =>
      _db.transaction(() async {
        await checkOut(shiftId, DateTime.now());
        await checkIn(userId, jobId: jobId);
      });

  /// [typed] means they forgot, and typed the time later.
  Future<void> checkOut(String id, DateTime at, {bool typed = false}) async {
    await (_db.update(_db.timeEntries)
          ..where((t) => t.id.equals(id) & t.clockOutAt.isNull()))
        .write(
      TimeEntriesCompanion(
        clockOutAt: Value(at),
        outTyped: Value(typed),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }
}

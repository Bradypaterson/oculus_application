import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../auth/auth_controller.dart';
import '../auth/auth_repository.dart';
import '../jobs/job_status.dart';
import '../settings/preferences.dart';
import '../sync/sync_service.dart' show SyncNews;

final jobAlertsProvider = Provider<JobAlerts>((ref) => JobAlerts(ref));

/// Whether the phone lets Mendstead show notifications. Asks the first time.
final alertsAllowedProvider = FutureProvider.autoDispose<bool>(
  (ref) => ref.watch(jobAlertsProvider).askPermission(),
);

/// What a tapped check-out reminder carries instead of a job id.
const timeClockPayload = 'timeclock';

/// What a tapped announcement carries.
const newsPayload = 'announcement';

/// What a tapped alert about a report carries.
const feedbackPayload = 'feedback';

/// Notifications made by the phone itself.
///
/// REMINDERS are handed to the phone ahead of time, so they show even when the
/// app is closed. NEW JOB, ASSIGNED and ANNOUNCEMENTS show when a sync brings them,
/// which only happens while the app is open. Showing those with the app closed
/// needs server push (Apple's paid developer program).
class JobAlerts {
  JobAlerts(this._ref);
  final Ref _ref;

  final _plugin = FlutterLocalNotificationsPlugin();
  Future<bool>? _setup;
  String? _lastPlan;
  Future<void> _refreshing = Future.value();
  String? _waitingJobId;
  void Function(String jobId)? _openJob;

  // iOS keeps at most 64 waiting notifications per app.
  static const _maxReminders = 50;

  static bool get isSupported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.android);

  /// The sound every notification makes, a Cmaj7 chord. The file is in
  /// ios/Runner and in android/app/src/main/res/raw. Android fixes a channel's
  /// sound the first time it's used, so a new sound there needs new channel ids
  /// below.
  static const _chime = 'oculus_chime';

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'jobs_chime',
      'Jobs',
      channelDescription: 'New jobs, assignments and reminders',
      sound: RawResourceAndroidNotificationSound(_chime),
      importance: Importance.high,
      priority: Priority.high,
    ),
    iOS: DarwinNotificationDetails(sound: '$_chime.wav'),
  );

  // Its own channel, so Android can mute these without muting jobs.
  static const _newsDetails = NotificationDetails(
    android: AndroidNotificationDetails(
      'news_chime',
      'Announcements',
      channelDescription: 'News about Mendstead',
      sound: RawResourceAndroidNotificationSound(_chime),
    ),
    iOS: DarwinNotificationDetails(sound: '$_chime.wav'),
  );

  Future<bool> _init() => _setup ??= _doInit();

  Future<bool> _doInit() async {
    if (!isSupported) return false;
    try {
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          ),
        ),
        onDidReceiveNotificationResponse: (r) => _tapped(r.payload),
      );
      // The app may have been opened by tapping one.
      final launch = await _plugin.getNotificationAppLaunchDetails();
      if (launch?.didNotificationLaunchApp ?? false) {
        _tapped(launch!.notificationResponse?.payload);
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Home calls this once someone is signed in. [openJob] shows a job.
  Future<void> attach(void Function(String jobId) openJob) async {
    _openJob = openJob;
    _openWaiting();
    await askPermission();
  }

  void detach() => _openJob = null;

  /// Asks the first time; afterwards just reports the answer.
  Future<bool> askPermission() async {
    if (!await _init()) return false;
    try {
      final bool? ok = defaultTargetPlatform == TargetPlatform.iOS
          ? await _plugin
              .resolvePlatformSpecificImplementation<
                  IOSFlutterLocalNotificationsPlugin>()
              ?.requestPermissions(alert: true, badge: false, sound: true)
          : await _plugin
              .resolvePlatformSpecificImplementation<
                  AndroidFlutterLocalNotificationsPlugin>()
              ?.requestNotificationsPermission();
      return ok ?? false;
    } catch (_) {
      return false;
    }
  }

  void _tapped(String? payload) {
    if (payload == null || payload.isEmpty) return;
    _waitingJobId = payload;
    _openWaiting();
  }

  void _openWaiting() {
    final id = _waitingJobId;
    final open = _openJob;
    if (id == null || open == null) return;
    _waitingJobId = null;
    open(id);
  }

  /// Shows what the last sync brought in, then refreshes the reminders.
  /// Never throws: a notification problem must not look like a sync problem.
  Future<void> afterSync(AppUser user, SyncNews news) async {
    try {
      if (!await _init()) return;
      final prefsController = _ref.read(preferencesProvider.notifier);
      await prefsController.ready;
      final prefs = _ref.read(preferencesProvider);

      final assigned = {
        for (final a in news.assignments)
          if (a.userId == user.id) a.jobId,
      };
      if (prefs.assigned) {
        await _announce(
          assigned,
          title: "You're on a new job",
          many: (n) => "You're on $n new jobs",
        );
      }
      if (prefs.newJobs && user.role.canManageJobs) {
        await _announce(
          // One alert is enough for a job they were also put on.
          prefs.assigned
              ? news.newJobIds.difference(assigned)
              : news.newJobIds,
          title: 'New job',
          many: (n) => '$n new jobs',
        );
      }
      await refreshReminders(user);
    } catch (_) {}
  }

  Future<void> _announce(
    Set<String> ids, {
    required String title,
    required String Function(int n) many,
  }) async {
    if (ids.isEmpty) return;
    final db = _ref.read(databaseProvider);
    final jobs = [
      for (final j in await (db.select(db.jobs)
            ..where((j) => j.id.isIn(ids) & j.deletedAt.isNull()))
          .get())
        if (j.jobStatus != JobStatus.completed) j,
    ];
    if (jobs.length > 3) {
      await _plugin.show(
        id: _idFor(title),
        title: many(jobs.length),
        body: 'Open Mendstead to see them.',
        notificationDetails: _details,
      );
      return;
    }
    for (final job in jobs) {
      await _plugin.show(
        id: _idFor('$title:${job.id}'),
        title: title,
        body: '${job.clientName}\n${formatJobRange(job.startAt, job.endAt)}',
        notificationDetails: _details,
        payload: job.id,
      );
    }
  }

  /// An announcement. Whether to show it is decided in announcements.dart.
  Future<void> showNews({
    required String id,
    required String title,
    required String body,
  }) async {
    try {
      if (!await _init()) return;
      await _plugin.show(
        id: _idFor('news:$id'),
        title: title,
        body: body,
        notificationDetails: _newsDetails,
        payload: newsPayload,
      );
    } catch (_) {}
  }

  /// News about reports. What to say is decided in feedback_repository.dart.
  Future<void> showFeedback({
    required String title,
    required String body,
  }) async {
    try {
      if (!await _init()) return;
      await _plugin.show(
        id: _idFor('feedback'),
        title: title,
        body: body,
        notificationDetails: _newsDetails,
        payload: feedbackPayload,
      );
    } catch (_) {}
  }

  /// Makes the reminders waiting on the phone match this person's jobs.
  /// One at a time, so an older plan can't finish after a newer one.
  Future<void> refreshReminders(AppUser user) =>
      _refreshing = _refreshing.then((_) => _refresh(user));

  Future<void> _refresh(AppUser user) async {
    try {
      if (!await _init()) return;
      final prefsController = _ref.read(preferencesProvider.notifier);
      await prefsController.ready;
      final prefs = _ref.read(preferencesProvider);
      final wanted = prefs.reminders
          ? await _upcoming(user.id, prefs.reminderMinutes)
          : const <({Job job, DateTime at})>[];

      final plan = [
        user.id,
        for (final w in wanted)
          '${w.job.id}|${w.at.millisecondsSinceEpoch}|${w.job.clientName}',
      ].join('\n');
      if (plan == _lastPlan) return;
      // Signed out in the meantime.
      if (_ref.read(authControllerProvider).user?.id != user.id) return;

      await _cancelWaiting();
      for (final w in wanted) {
        await _plugin.zonedSchedule(
          id: _idFor('reminder:${w.job.id}'),
          title: 'Upcoming job',
          body: '${w.job.clientName}\nStarts '
              '${DateFormat('EEE, MMM d, h:mm a').format(w.job.startAt!)}',
          // An exact moment, so the phone's time zone doesn't matter.
          scheduledDate: tz.TZDateTime.from(w.at, tz.UTC),
          notificationDetails: _details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          payload: w.job.id,
        );
      }
      _lastPlan = plan;
    } catch (_) {
      _lastPlan = null; // Try again after the next sync.
    }
  }

  Future<List<({Job job, DateTime at})>> _upcoming(
    String userId,
    int minutes,
  ) async {
    final db = _ref.read(databaseProvider);
    final mine = await (db.select(db.jobAssignments)
          ..where((a) => a.userId.equals(userId) & a.deletedAt.isNull()))
        .get();
    if (mine.isEmpty) return const [];
    final now = DateTime.now();
    final jobs = await (db.select(db.jobs)
          ..where((j) =>
              j.id.isIn({for (final a in mine) a.jobId}) &
              j.deletedAt.isNull() &
              j.startAt.isBiggerThanValue(now)))
        .get();
    final out = [
      for (final j in jobs)
        if (j.jobStatus != JobStatus.completed)
          (job: j, at: j.startAt!.subtract(Duration(minutes: minutes))),
    ]
        .where((r) => r.at.isAfter(now))
        .toList()
      ..sort((a, b) => a.at.compareTo(b.at));
    return out.take(_maxReminders).toList();
  }

  static final _checkoutId = _idFor('checkout');

  /// Reminds this person to check out at [at]. Null takes the reminder away.
  /// The phone shows it by itself, even with the app closed.
  Future<void> setCheckoutReminder(DateTime? at) async {
    try {
      if (!await _init()) return;
      await _plugin.cancel(id: _checkoutId);
      if (at == null || !at.isAfter(DateTime.now())) return;
      await _plugin.zonedSchedule(
        id: _checkoutId,
        title: "You're still checked in",
        body: "Don't forget to check out at the end of your day.",
        scheduledDate: tz.TZDateTime.from(at, tz.UTC),
        notificationDetails: _details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: timeClockPayload,
      );
    } catch (_) {}
  }

  /// Signing out: this person's reminders must not show to the next one.
  Future<void> clear() async {
    _lastPlan = null;
    _waitingJobId = null;
    try {
      if (await _init()) await _plugin.cancelAll();
    } catch (_) {}
  }

  /// Removes only job reminders that haven't been shown yet.
  Future<void> _cancelWaiting() async {
    for (final p in await _plugin.pendingNotificationRequests()) {
      if (p.id != _checkoutId) await _plugin.cancel(id: p.id);
    }
  }

  /// The same text always gives the same number (FNV-1a, 31 bits), so a
  /// repeated alert replaces the old one.
  static int _idFor(String text) {
    var h = 0x811c9dc5;
    for (final c in text.codeUnits) {
      h = ((h ^ c) * 0x01000193) & 0xffffffff;
    }
    return h & 0x7fffffff;
  }
}

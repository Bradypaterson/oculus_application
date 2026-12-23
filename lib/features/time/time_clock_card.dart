import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../auth/auth_controller.dart';
import '../jobs/job_picker.dart';
import '../notifications/job_alerts.dart';
import '../sync/sync_controller.dart';
import 'my_hours_screen.dart';
import 'pay_period.dart';
import 'time_repository.dart';
import 'time_widgets.dart';

/// Check in and out, at the top of Home for employees and managers.
class TimeClockCard extends ConsumerStatefulWidget {
  const TimeClockCard({super.key, this.opensHours = true});

  /// Whether tapping the card opens My hours.
  final bool opensHours;

  @override
  ConsumerState<TimeClockCard> createState() => _TimeClockCardState();
}

class _TimeClockCardState extends ConsumerState<TimeClockCard> {
  /// After this long they probably forgot to check out.
  static const _forgotAfter = Duration(hours: 14);

  late final Timer _tick;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    // Keeps "3h 12m" moving.
    _tick = Timer.periodic(const Duration(seconds: 20), (_) => setState(() {}));
    // Keeps the phone's reminder matching the shift.
    final alerts = ref.read(jobAlertsProvider);
    ref.listenManual(checkoutReminderProvider, (_, next) {
      if (next.hasValue) alerts.setCheckoutReminder(next.value);
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    _tick.cancel();
    super.dispose();
  }

  void _snack(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _run(Future<void> Function() work) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await work();
    } catch (e) {
      _snack("Couldn't save: $e");
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _syncSoon() {
    if (mounted) unawaited(ref.read(syncControllerProvider.notifier).syncNow());
  }

  Future<JobChoice?> _pickJob() => showJobPicker(
        context,
        title: 'Which job are you on?',
        noJob: (title: 'No job', subtitle: 'Shop, driving, office'),
      );

  Future<void> _checkIn() => _run(() async {
        final user = ref.read(authControllerProvider).user;
        final repo = ref.read(timeRepositoryProvider);
        if (user == null) return;
        final choice = await _pickJob();
        if (choice == null) return;
        await repo.checkIn(user.id, jobId: choice.job?.id);
        _syncSoon();
      });

  Future<void> _switch(Shift shift) => _run(() async {
        final user = ref.read(authControllerProvider).user;
        final repo = ref.read(timeRepositoryProvider);
        if (user == null) return;
        final choice = await _pickJob();
        if (choice == null || choice.job?.id == shift.jobId) return;
        await repo.switchJob(user.id, shift.id, choice.job?.id);
        _syncSoon();
      });

  Future<void> _checkOut(Shift shift) => _run(() async {
        final repo = ref.read(timeRepositoryProvider);
        final forgot = DateTime.now().difference(shift.start) > _forgotAfter;
        if (forgot) {
          final end = await _askEnd(shift);
          if (end == null) return;
          await repo.checkOut(shift.id, end, typed: true);
        } else {
          final ok = await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text('Check out?'),
              content: Text("You've been checked in for "
                  '${formatMinutes(DateTime.now().difference(shift.start).inMinutes)}.'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child: const Text('Check out'),
                ),
              ],
            ),
          );
          if (ok != true) return;
          await repo.checkOut(shift.id, DateTime.now());
        }
        _syncSoon();
      });

  /// They forgot: ask when they really finished.
  Future<DateTime?> _askEnd(Shift shift) async {
    final usual = ref.read(payScheduleProvider).checkoutMinutes;
    final picked = await showTimePicker(
      context: context,
      helpText: 'When did you finish on '
          '${DateFormat('EEE, MMM d').format(shift.start)}?',
      initialTime: TimeOfDay(hour: usual ~/ 60, minute: usual % 60),
    );
    if (picked == null) return null;
    final d = shift.start;
    var end = DateTime(d.year, d.month, d.day, picked.hour, picked.minute);
    // Earlier than the start means after midnight.
    if (!end.isAfter(d)) {
      end = DateTime(d.year, d.month, d.day + 1, picked.hour, picked.minute);
    }
    if (end.isAfter(DateTime.now())) {
      _snack("That time hasn't happened yet.");
      return null;
    }
    return end;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final state = ref.watch(openShiftProvider);
    if (!state.hasValue) return const SizedBox.shrink();
    final shift = state.value;

    final String title, detail;
    if (shift == null) {
      final today = dateOnly(DateTime.now());
      final done = totalMinutes(
        (ref.watch(myShiftsProvider).value ?? const <Shift>[])
            .where((s) => s.day == today),
      );
      title = 'Not checked in';
      detail = done == 0
          ? 'Check in when you start work'
          : '${formatMinutes(done)} so far today';
    } else {
      final now = DateTime.now();
      final since = shift.day == dateOnly(now)
          ? formatTime(shift.start)
          : DateFormat('EEE, MMM d, h:mm a').format(shift.start);
      title = 'Checked in • '
          '${formatMinutes(now.difference(shift.start).inMinutes)}';
      final job = shift.jobId == null
          ? 'No job'
          : ref.watch(jobNamesProvider).value?[shift.jobId] ?? 'Job';
      detail = '$job • since $since';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: !widget.opensHours
            ? null
            : () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                      builder: (_) => const MyHoursScreen()),
                ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: shift == null ? null : colors.green,
                      ),
                    ),
                    Text(detail, style: theme.textTheme.bodySmall),
                    // After a forgotten check-out, that comes first.
                    if (shift != null &&
                        DateTime.now().difference(shift.start) <= _forgotAfter)
                      InkWell(
                        onTap: _busy ? null : () => _switch(shift),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 6, bottom: 2),
                          child: Text(
                            'Switch job',
                            style: TextStyle(color: theme.colorScheme.primary),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              shift == null
                  ? FilledButton(
                      onPressed: _busy ? null : _checkIn,
                      child: const Text('Check in'),
                    )
                  : OutlinedButton(
                      onPressed: _busy ? null : () => _checkOut(shift),
                      child: const Text('Check out'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

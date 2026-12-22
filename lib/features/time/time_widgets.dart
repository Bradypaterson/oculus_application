import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../jobs/job_picker.dart';
import 'pay_period.dart';

final _time = DateFormat('h:mm a');
final _money = NumberFormat.currency(locale: 'en_CA', symbol: r'$');

String formatTime(DateTime t) => _time.format(t);
String formatMoney(double v) => _money.format(v);

/// "4:00 PM" from minutes after midnight.
String formatTimeOfDay(int minutes) =>
    _time.format(DateTime(2000, 1, 1, 0, minutes));

/// "Dec 14 – Dec 27, 2026"
String formatPeriod(PayPeriod p) => '${DateFormat('MMM d').format(p.start)} – '
    '${DateFormat('MMM d, y').format(p.lastDay)}';

/// Steps through pay periods. The current one is the last.
class PeriodBar extends StatelessWidget {
  const PeriodBar({
    super.key,
    required this.schedule,
    required this.period,
    required this.onChanged,
  });

  final PaySchedule schedule;
  final PayPeriod period;
  final ValueChanged<PayPeriod> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCurrent = period.contains(DateTime.now());
    return Row(
      children: [
        IconButton(
          tooltip: 'Earlier pay period',
          icon: const Icon(Icons.chevron_left),
          onPressed: () => onChanged(schedule.before(period)),
        ),
        Expanded(
          child: Column(
            children: [
              Text(formatPeriod(period), style: theme.textTheme.titleMedium),
              Text(
                isCurrent ? 'Current pay period' : 'Pay period',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Later pay period',
          icon: const Icon(Icons.chevron_right),
          onPressed: isCurrent ? null : () => onChanged(schedule.after(period)),
        ),
      ],
    );
  }
}

/// Shifts grouped by week and day, newest week first.
class ShiftList extends ConsumerWidget {
  const ShiftList({
    super.key,
    required this.schedule,
    required this.period,
    required this.shifts,
    this.onTap,
  });

  final PaySchedule schedule;
  final PayPeriod period;

  /// Only shifts that started inside [period].
  final List<Shift> shifts;
  final void Function(Shift shift)? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final jobs = ref.watch(jobNamesProvider).value ?? const <String, String>{};
    final muted = TextStyle(color: theme.colorScheme.onSurfaceVariant);
    if (shifts.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Text('No hours in this pay period.',
            textAlign: TextAlign.center, style: muted),
      );
    }
    return Column(
      children: [
        for (final week in schedule.weeksOf(period).reversed)
          _week(theme, jobs, week),
      ],
    );
  }

  Widget _week(ThemeData theme, Map<String, String> jobs, DateTime week) {
    final next = addDays(week, 7);
    final mine = [
      for (final s in shifts)
        if (!s.start.isBefore(week) && s.start.isBefore(next)) s,
    ]..sort((a, b) => a.start.compareTo(b.start));
    if (mine.isEmpty) return const SizedBox.shrink();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: [
                Expanded(
                  child: Text('Week of ${DateFormat('MMM d').format(week)}',
                      style: theme.textTheme.titleSmall),
                ),
                Text(formatMinutes(totalMinutes(mine)),
                    style: theme.textTheme.titleSmall),
              ],
            ),
          ),
          for (final s in mine)
            ListTile(
              dense: true,
              title: Text(DateFormat('EEE, MMM d').format(s.start)),
              subtitle: Text([
                '${formatTime(s.start)} – '
                    '${s.end == null ? 'now' : formatTime(s.end!)}'
                    '${s.end != null && dateOnly(s.end!) != s.day ? ' (next day)' : ''}',
                if (s.jobId != null) jobs[s.jobId] ?? 'Unknown job',
                if (s.endTyped) 'Forgot to check out, typed the time later',
                if (s.edited) 'Changed by an owner',
                if (s.sentLate)
                  'Check-in reached the server '
                      '${DateFormat('MMM d, h:mm a').format(s.sentAt!)}',
                if (shifts.any(s.overlaps)) 'Overlaps another shift',
              ].join('\n')),
              trailing: Text(
                s.end == null ? 'Checked in' : formatMinutes(s.minutes),
                style: theme.textTheme.bodyMedium,
              ),
              onTap: onTap == null ? null : () => onTap!(s),
            ),
        ],
      ),
    );
  }
}

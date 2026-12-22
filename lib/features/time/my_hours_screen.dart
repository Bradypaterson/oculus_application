import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'pay_period.dart';
import 'time_clock_card.dart';
import 'time_repository.dart';
import 'time_widgets.dart';

/// An employee's or manager's own hours. Pay is not shown here.
class MyHoursScreen extends ConsumerStatefulWidget {
  const MyHoursScreen({super.key});

  @override
  ConsumerState<MyHoursScreen> createState() => _MyHoursScreenState();
}

class _MyHoursScreenState extends ConsumerState<MyHoursScreen> {
  /// A day inside the period on screen.
  DateTime _day = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final schedule = ref.watch(payScheduleProvider);
    final period = schedule.periodFor(_day);
    final shifts = [
      for (final s in ref.watch(myShiftsProvider).value ?? const <Shift>[])
        if (period.contains(s.start)) s,
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('My hours')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TimeClockCard(opensHours: false),
          PeriodBar(
            schedule: schedule,
            period: period,
            onChanged: (p) => setState(() => _day = p.start),
          ),
          const SizedBox(height: 12),
          Text(
            formatMinutes(totalMinutes(shifts)),
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          ShiftList(schedule: schedule, period: period, shifts: shifts),
        ],
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../jobs/job_picker.dart';
import 'hours_export.dart';
import 'hours_repository.dart';
import 'pay_period.dart';
import 'person_hours_screen.dart';
import 'time_repository.dart';
import 'time_widgets.dart';

/// Owners: everyone's hours and pay, one pay period at a time.
class HoursScreen extends ConsumerStatefulWidget {
  const HoursScreen({super.key});

  @override
  ConsumerState<HoursScreen> createState() => _HoursScreenState();
}

class _HoursScreenState extends ConsumerState<HoursScreen> {
  /// A day inside the period on screen.
  DateTime _day = DateTime.now();

  void _open(PersonHours person, PayPeriod period) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) =>
              PersonHoursScreen(userId: person.id, day: period.start),
        ),
      );

  Future<void> _export(List<PersonHours> people, PayPeriod period) async {
    final messenger = ScaffoldMessenger.of(context);
    final box = context.findRenderObject() as RenderBox?;
    final size = box?.size;
    try {
      await shareHours(
        people: people,
        jobNames: await ref.read(jobNamesProvider.future),
        period: period,
        // iPads need to know where to point the share sheet.
        origin: size == null
            ? null
            : Rect.fromLTWH(size.width / 2, 80, 1, 1),
      );
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Could not export: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    // Kept loaded so the export has every job's name.
    ref.watch(jobNamesProvider);
    final schedule = ref.watch(payScheduleProvider);
    final period = schedule.periodFor(_day);
    final hours = ref.watch(companyHoursProvider(period));
    final people = hours.value;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hours'),
        actions: [
          IconButton(
            tooltip: 'Export for payroll',
            icon: const Icon(Icons.ios_share),
            onPressed: people == null || people.isEmpty
                ? null
                : () => _export(people, period),
          ),
          IconButton(
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(companyHoursProvider(period)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          PeriodBar(
            schedule: schedule,
            period: period,
            onChanged: (p) => setState(() => _day = p.start),
          ),
          const SizedBox(height: 12),
          if (people != null) ...[
            if (hours.hasError)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text('Showing older numbers. ${hours.error}'),
              ),
            ..._content(people, schedule, period),
          ] else if (hours.hasError)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Text('${hours.error}', textAlign: TextAlign.center),
            )
          else
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  List<Widget> _content(
    List<PersonHours> people,
    PaySchedule schedule,
    PayPeriod period,
  ) {
    final theme = Theme.of(context);
    if (people.isEmpty) {
      return const [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 24),
          child: Text('No employees or managers yet.',
              textAlign: TextAlign.center),
        ),
      ];
    }
    final minutes = people.fold(0, (sum, p) => sum + p.minutes);
    final pay = people.fold(0.0, (sum, p) => sum + p.pay.amount);
    final here = people.where((p) => p.checkedIn).length;

    Widget stat(String value, String label) => Expanded(
          child: Column(
            children: [
              FittedBox(
                child: Text(value, style: theme.textTheme.titleLarge),
              ),
              Text(label, style: theme.textTheme.bodySmall),
            ],
          ),
        );

    return [
      Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              stat(formatMinutes(minutes), 'total'),
              stat(formatMoney(pay), 'pay'),
              stat('$here', 'checked in'),
            ],
          ),
        ),
      ),
      Card(
        margin: const EdgeInsets.only(bottom: 16),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            for (final p in people)
              ListTile(
                leading: Icon(
                  Icons.circle,
                  size: 12,
                  color: p.checkedIn
                      ? AppColors.of(context).green
                      : AppColors.of(context).border,
                ),
                minLeadingWidth: 12,
                title: Text(p.name),
                subtitle: Text([
                  p.role?.label ?? 'Account deleted',
                  if (p.checkedIn) 'Checked in',
                ].join(' • ')),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(formatMinutes(p.minutes),
                        style: theme.textTheme.titleSmall),
                    Text(
                      p.pay.missingRate || p.rates.isEmpty
                          ? 'Set rate'
                          : formatMoney(p.pay.amount),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
                onTap: () => _open(p, period),
              ),
          ],
        ),
      ),
      for (final week in schedule.weeksOf(period))
        _WeekSheet(
          week: week,
          period: period,
          people: people,
          onTap: (p) => _open(p, period),
        ),
      Text(
        'A shift counts once the person checks out, on the day it started. '
        'Pay is hours times the hourly rate. It does not include overtime, '
        'holiday pay, unpaid breaks or deductions.',
        style: theme.textTheme.bodySmall,
      ),
    ];
  }
}

/// One week: people down the side, days across the top.
class _WeekSheet extends StatelessWidget {
  const _WeekSheet({
    required this.week,
    required this.period,
    required this.people,
    required this.onTap,
  });

  final DateTime week;
  final PayPeriod period;
  final List<PersonHours> people;
  final void Function(PersonHours person) onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Days outside the pay period belong to another one, so they're left out.
    final days = [
      for (var i = 0; i < 7; i++)
        if (period.contains(addDays(week, i))) addDays(week, i),
    ];
    String cell(int m) => m == 0 ? '–' : formatMinutesShort(m);
    const bold = TextStyle(fontWeight: FontWeight.w700);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(
              '${DateFormat('MMM d').format(days.first)} – '
              '${DateFormat('MMM d').format(days.last)}',
              style: theme.textTheme.titleMedium,
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columnSpacing: 18,
              horizontalMargin: 16,
              showCheckboxColumn: false,
              columns: [
                const DataColumn(label: Text('Name')),
                for (final d in days)
                  DataColumn(
                    numeric: true,
                    label: Text(DateFormat('EEE\nd').format(d),
                        textAlign: TextAlign.right),
                  ),
                const DataColumn(
                    numeric: true, label: Text('Total', style: bold)),
              ],
              rows: [
                for (final p in people)
                  DataRow(
                    onSelectChanged: (_) => onTap(p),
                    cells: [
                      DataCell(Text(p.name)),
                      for (final d in days) DataCell(Text(cell(p.minutesOn(d)))),
                      DataCell(Text(
                        cell(days.fold(0, (sum, d) => sum + p.minutesOn(d))),
                        style: bold,
                      )),
                    ],
                  ),
                DataRow(
                  cells: [
                    const DataCell(Text('Everyone', style: bold)),
                    for (final d in days)
                      DataCell(Text(
                        cell(people.fold(0, (sum, p) => sum + p.minutesOn(d))),
                        style: bold,
                      )),
                    DataCell(Text(
                      cell(people.fold(
                        0,
                        (sum, p) =>
                            sum + days.fold(0, (s, d) => s + p.minutesOn(d)),
                      )),
                      style: bold,
                    )),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

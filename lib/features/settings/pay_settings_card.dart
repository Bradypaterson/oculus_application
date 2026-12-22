import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../time/pay_period.dart';
import '../time/time_widgets.dart';

/// Owners: how often people are paid, and when to remind them to check out.
/// Saved with the Save button, like the lists below it.
class PaySettingsCard extends StatelessWidget {
  const PaySettingsCard({
    super.key,
    required this.schedule,
    required this.onChanged,
  });

  final PaySchedule schedule;
  final ValueChanged<PaySchedule> onChanged;

  Future<void> _pickStart(BuildContext context) async {
    final d = await showDatePicker(
      context: context,
      helpText: 'First day of a pay period',
      initialDate: schedule.startDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(DateTime.now().year + 2),
    );
    if (d != null) onChanged(schedule.copyWith(startDate: d));
  }

  Future<void> _pickReminder(BuildContext context) async {
    final m = schedule.checkoutMinutes;
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: m ~/ 60, minute: m % 60),
    );
    if (t != null) {
      onChanged(schedule.copyWith(checkoutMinutes: t.hour * 60 + t.minute));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Hours and pay periods', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            DropdownButtonFormField<PayFrequency>(
              key: ValueKey(schedule.frequency),
              initialValue: schedule.frequency,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Pay period',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final f in PayFrequency.values)
                  DropdownMenuItem(value: f, child: Text(f.label)),
              ],
              onChanged: (f) => onChanged(schedule.copyWith(frequency: f)),
            ),
            if (schedule.frequency.needsStartDate)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Starts on'),
                subtitle: const Text('The first day of any pay period'),
                trailing:
                    Text(DateFormat('EEE, MMM d, y').format(schedule.startDate)),
                onTap: () => _pickStart(context),
              ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Current pay period'),
              trailing: Text(formatPeriod(schedule.periodFor(DateTime.now()))),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Check-out reminder'),
              subtitle: const Text('For anyone still checked in'),
              trailing: Text(formatTimeOfDay(schedule.checkoutMinutes)),
              onTap: () => _pickReminder(context),
            ),
          ],
        ),
      ),
    );
  }
}

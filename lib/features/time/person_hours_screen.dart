import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../auth/auth_controller.dart';
import '../jobs/job_picker.dart';
import 'hours_repository.dart';
import 'pay_period.dart';
import 'time_repository.dart';
import 'time_widgets.dart';

/// Owners: one person's shifts, pay and hourly rate.
class PersonHoursScreen extends ConsumerStatefulWidget {
  const PersonHoursScreen({super.key, required this.userId, required this.day});

  final String userId;

  /// A day inside the pay period to open on.
  final DateTime day;

  @override
  ConsumerState<PersonHoursScreen> createState() => _PersonHoursScreenState();
}

class _PersonHoursScreenState extends ConsumerState<PersonHoursScreen> {
  late DateTime _day = widget.day;

  Future<void> _save(Future<void> Function(HoursRepository repo) work) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await work(ref.read(hoursRepositoryProvider));
      // Every period: a new rate or a moved shift can change others too.
      if (mounted) ref.invalidate(companyHoursProvider);
    } on HoursException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  Future<void> _editShift(
    PersonHours person,
    PayPeriod period,
    Shift? shift,
  ) async {
    final today = dateOnly(DateTime.now());
    final result = await showDialog<_ShiftEdit>(
      context: context,
      builder: (_) => _ShiftDialog(
        name: person.name,
        shift: shift,
        initialDay: period.contains(today) ? today : period.start,
      ),
    );
    if (result == null) return;
    if (result.delete) {
      await _save((r) => r.deleteShift(shift!.id));
      return;
    }
    await _save((r) => r.saveShift(
          id: shift?.id ?? const Uuid().v4(),
          userId: person.id,
          start: result.start!,
          end: result.end,
          jobId: result.jobId,
        ));
  }

  Future<void> _editRate(PersonHours person, PayPeriod period) async {
    final companyId = ref.read(authControllerProvider).user?.companyId;
    if (companyId == null) return;
    final result = await showDialog<PayRate>(
      context: context,
      builder: (_) => _RateDialog(person: person, periodStart: period.start),
    );
    if (result == null) return;
    await _save((r) => r.setRate(
          companyId: companyId,
          userId: person.id,
          hourly: result.hourly,
          from: result.from,
        ));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final schedule = ref.watch(payScheduleProvider);
    final period = schedule.periodFor(_day);
    final hours = ref.watch(companyHoursProvider(period));

    PersonHours? person;
    for (final p in hours.value ?? const <PersonHours>[]) {
      if (p.id == widget.userId) person = p;
    }
    final p = person;

    return Scaffold(
      appBar: AppBar(title: Text(p?.name ?? 'Hours')),
      // Someone whose account was deleted can't get new shifts.
      floatingActionButton: p == null || p.role == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _editShift(p, period, null),
              icon: const Icon(Icons.add),
              label: const Text('Add shift'),
            ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        children: [
          PeriodBar(
            schedule: schedule,
            period: period,
            onChanged: (next) => setState(() => _day = next.start),
          ),
          const SizedBox(height: 12),
          if (p != null)
            ..._content(theme, p, schedule, period)
          else if (hours.isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(child: CircularProgressIndicator()),
            )
          else
            Text(
              hours.hasError
                  ? '${hours.error}'
                  : 'No hours in this pay period.',
              textAlign: TextAlign.center,
            ),
        ],
      ),
    );
  }

  List<Widget> _content(
    ThemeData theme,
    PersonHours p,
    PaySchedule schedule,
    PayPeriod period,
  ) {
    final pay = p.pay;
    final today = dateOnly(DateTime.now());
    final rate =
        rateOn(p.rates, period.contains(today) ? today : period.lastDay);
    final canEdit = p.role != null;
    return [
      Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(formatMinutes(p.minutes),
                        style: theme.textTheme.headlineSmall),
                  ),
                  Text(formatMoney(pay.amount),
                      style: theme.textTheme.headlineSmall),
                ],
              ),
            ),
            if (pay.missingRate)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Some of these hours have no rate, so they are not in the pay.',
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
            ListTile(
              leading: const Icon(Icons.payments_outlined),
              title: const Text('Hourly rate'),
              subtitle: p.rates.length < 2
                  ? null
                  : Text('Changed ${[
                      for (final r in [...p.rates]
                        ..sort((a, b) => b.from.compareTo(a.from)))
                        if (r.from.year > 2000)
                          '${DateFormat('MMM d, y').format(r.from)} to '
                              '${formatMoney(r.hourly)}',
                    ].join(', ')}'),
              trailing: Text(
                rate == null ? 'Not set' : formatMoney(rate),
                style: theme.textTheme.titleMedium,
              ),
              onTap: canEdit ? () => _editRate(p, period) : null,
            ),
          ],
        ),
      ),
      ShiftList(
        schedule: schedule,
        period: period,
        shifts: p.shifts,
        onTap: (s) => _editShift(p, period, s),
      ),
    ];
  }
}

class _ShiftEdit {
  const _ShiftEdit.save(this.start, this.end, this.jobId) : delete = false;
  const _ShiftEdit.delete()
      : start = null,
        end = null,
        jobId = null,
        delete = true;
  final DateTime? start;
  final DateTime? end;
  final String? jobId;
  final bool delete;
}

class _ShiftDialog extends ConsumerStatefulWidget {
  const _ShiftDialog({
    required this.name,
    required this.shift,
    required this.initialDay,
  });

  final String name;
  final Shift? shift;
  final DateTime initialDay;

  @override
  ConsumerState<_ShiftDialog> createState() => _ShiftDialogState();
}

class _ShiftDialogState extends ConsumerState<_ShiftDialog> {
  late String? _jobId = widget.shift?.jobId;
  late DateTime _day = widget.shift?.day ?? widget.initialDay;
  late TimeOfDay _start = widget.shift == null
      ? const TimeOfDay(hour: 8, minute: 0)
      : TimeOfDay.fromDateTime(widget.shift!.start);
  late TimeOfDay? _end = widget.shift == null
      ? const TimeOfDay(hour: 16, minute: 0)
      : widget.shift!.end == null
          ? null
          : TimeOfDay.fromDateTime(widget.shift!.end!);
  bool _startChanged = false;
  bool _endChanged = false;
  String? _error;

  DateTime _at(DateTime day, TimeOfDay t) =>
      DateTime(day.year, day.month, day.day, t.hour, t.minute);

  Future<void> _pickDay() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _day,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (d == null) return;
    setState(() {
      _day = dateOnly(d);
      _startChanged = _endChanged = true;
    });
  }

  void _save() {
    final old = widget.shift;
    // Keep the exact seconds of a time that wasn't touched.
    final start = old != null && !_startChanged ? old.start : _at(_day, _start);
    DateTime? end;
    if (old != null && !_endChanged) {
      end = old.end;
    } else if (_end != null) {
      end = _at(_day, _end!);
      // Earlier than the start means after midnight.
      if (!end.isAfter(start)) end = _at(addDays(_day, 1), _end!);
    }
    final now = DateTime.now();
    if (start.isAfter(now) || (end != null && end.isAfter(now))) {
      setState(() => _error = "That time hasn't happened yet.");
      return;
    }
    if (end != null && !end.isAfter(start)) {
      setState(() => _error = 'The end must be after the start.');
      return;
    }
    if (end != null && end.difference(start) > const Duration(hours: 24)) {
      setState(() => _error = "A shift can't be longer than 24 hours.");
      return;
    }
    Navigator.pop(context, _ShiftEdit.save(start, end, _jobId));
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete this shift?'),
        content: Text('It will no longer count toward the hours for '
            '${widget.name}.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok == true && mounted) {
      Navigator.pop(context, const _ShiftEdit.delete());
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      title: Text(widget.shift == null ? 'Add shift' : 'Edit shift'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Day'),
            trailing: Text(DateFormat('EEE, MMM d, y').format(_day)),
            onTap: _pickDay,
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Start'),
            trailing: Text(_start.format(context)),
            onTap: () async {
              final t =
                  await showTimePicker(context: context, initialTime: _start);
              if (t != null) {
                setState(() {
                  _start = t;
                  _startChanged = true;
                });
              }
            },
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('End'),
            trailing: Text(_end?.format(context) ?? 'Still checked in'),
            onTap: () async {
              final t = await showTimePicker(
                context: context,
                initialTime: _end ?? const TimeOfDay(hour: 16, minute: 0),
              );
              if (t != null) {
                setState(() {
                  _end = t;
                  _endChanged = true;
                });
              }
            },
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Job'),
            subtitle: Text(_jobId == null
                ? 'No job'
                : ref.watch(jobNamesProvider).value?[_jobId] ?? 'Unknown job'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              final choice = await showJobPicker(
                context,
                title: 'Which job was it?',
                noJob: (title: 'No job', subtitle: 'Shop, driving, office'),
              );
              if (choice != null) setState(() => _jobId = choice.job?.id);
            },
          ),
          if (_error != null)
            Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
        ],
      ),
      actions: [
        if (widget.shift != null)
          TextButton(onPressed: _delete, child: const Text('Delete')),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: const Text('Save')),
      ],
    );
  }
}

class _RateDialog extends StatefulWidget {
  const _RateDialog({required this.person, required this.periodStart});

  final PersonHours person;
  final DateTime periodStart;

  @override
  State<_RateDialog> createState() => _RateDialogState();
}

class _RateDialogState extends State<_RateDialog> {
  final _rate = TextEditingController();
  late DateTime _from = widget.periodStart;
  String? _error;

  /// The first rate covers all their hours. Later ones start on a day.
  bool get _first => widget.person.rates.isEmpty;

  @override
  void dispose() {
    _rate.dispose();
    super.dispose();
  }

  void _save() {
    final v = double.tryParse(
        _rate.text.trim().replaceAll(r'$', '').replaceAll(',', '.'));
    if (v == null || v < 0 || v >= 1000) {
      setState(() => _error = 'Enter a rate like 25.50');
      return;
    }
    Navigator.pop(context, PayRate(v, _first ? DateTime(2000) : _from));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Hourly rate for ${widget.person.name}'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _rate,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Rate per hour',
              prefixText: r'$ ',
              errorText: _error,
              border: const OutlineInputBorder(),
            ),
          ),
          if (!_first) ...[
            const SizedBox(height: 8),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Starts on'),
              subtitle: const Text('Earlier days keep the old rate'),
              trailing: Text(DateFormat('MMM d, y').format(_from)),
              onTap: () async {
                final d = await showDatePicker(
                  context: context,
                  initialDate: _from,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(DateTime.now().year + 2),
                );
                if (d != null) setState(() => _from = dateOnly(d));
              },
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: const Text('Save')),
      ],
    );
  }
}

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../auth/auth_controller.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import 'job_address.dart';
import 'job_repository.dart';
import 'job_status.dart';
import 'job_weather.dart';

/// One address being edited: a label and the address itself.
class _AddressRow {
  _AddressRow(JobAddress a)
      : choice = addressLabels.contains(a.label) ? a.label : _other,
        custom = TextEditingController(
            text: addressLabels.contains(a.label) ? '' : a.label),
        street = TextEditingController(text: a.street),
        city = TextEditingController(text: a.city),
        province = TextEditingController(text: a.province),
        postal = TextEditingController(text: a.postal);

  static const _other = 'Other';

  String choice;
  final TextEditingController custom;
  final TextEditingController street;
  final TextEditingController city;
  final TextEditingController province;
  final TextEditingController postal;

  bool get isOther => choice == _other;

  JobAddress get value => JobAddress(
        label: isOther ? custom.text.trim() : choice,
        street: street.text.trim(),
        city: city.text.trim(),
        // "on" becomes "ON". A name spelled out is left alone.
        province: province.text.trim().length == 2
            ? province.text.trim().toUpperCase()
            : province.text.trim(),
        postal: tidyPostal(postal.text),
      );

  void dispose() {
    custom.dispose();
    street.dispose();
    city.dispose();
    province.dispose();
    postal.dispose();
  }
}

/// One part of a job that can be edited by itself.
enum JobSection {
  overview('Job type and status'),
  schedule('Schedule'),
  property('Property and claim'),
  client('Client and insurance'),
  notes('Notes');

  const JobSection(this.title);
  final String title;
}

/// Create a job (job == null) or edit/view an existing one. Creating one closes
/// the screen with the new job's id.
/// With [section], only that part of an existing job is shown and changed.
/// Roles without `canManageJobs` get a read-only view.
class JobFormScreen extends ConsumerStatefulWidget {
  const JobFormScreen({super.key, this.job, this.section})
      : assert(section == null || job != null);

  final Job? job;
  final JobSection? section;

  @override
  ConsumerState<JobFormScreen> createState() => _JobFormScreenState();
}

class _JobFormScreenState extends ConsumerState<JobFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _client;
  late final List<_AddressRow> _addresses;
  late final TextEditingController _claim;
  late final TextEditingController _phone;
  late final TextEditingController _carrier;
  late final TextEditingController _adjuster;
  late final TextEditingController _branch;
  late final TextEditingController _notes;
  late String _category;
  late String _workType;
  late JobStatus _status;
  late DateTime _start;
  late DateTime _end;
  bool _saving = false;
  String? _dateError;

  @override
  void initState() {
    super.initState();
    final j = widget.job;
    final settings =
        ref.read(settingsProvider).value ?? CompanySettings.defaults();
    _client = TextEditingController(text: j?.clientName ?? '');
    _addresses = [
      if (j == null)
        _blankAddress(riskLocationLabel)
      else
        for (final a in j.addresses) _AddressRow(a),
    ];
    _claim = TextEditingController(text: j?.claimNumber ?? '');
    _phone = TextEditingController(text: j?.clientPhone ?? '');
    _carrier = TextEditingController(text: j?.insuranceCarrier ?? '');
    _adjuster = TextEditingController(text: j?.adjusterName ?? '');
    _branch = TextEditingController(text: j?.branch ?? '');
    _notes = TextEditingController(text: j?.notes ?? '');
    _category = j?.jobCategory ?? settings.jobCategories.first.id;
    _workType = j?.lossType ?? settings.workTypes.first.id;
    _status = j?.jobStatus ?? JobStatus.notStarted;
    final now = DateTime.now();
    _start = j?.startAt ?? DateTime(now.year, now.month, now.day, now.hour + 1);
    _end = j?.endAt ?? _start.add(const Duration(hours: 8));
  }

  /// Starts with the province of the newest job, since most are in the same one.
  _AddressRow _blankAddress(String label) {
    final jobs = [...ref.read(jobsProvider).value ?? const <Job>[]]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final province = jobs
        .map((j) => mainJobAddress(j.addresses).province)
        .firstWhere((p) => p.isNotEmpty, orElse: () => '');
    return _AddressRow(
      JobAddress(label: label, street: '', province: province),
    );
  }

  @override
  void dispose() {
    _client.dispose();
    for (final a in _addresses) {
      a.dispose();
    }
    _claim.dispose();
    _phone.dispose();
    _carrier.dispose();
    _adjuster.dispose();
    _branch.dispose();
    _notes.dispose();
    super.dispose();
  }

  /// If an owner deleted an option that this job still uses, keep showing it.
  List<ListOption> _withCurrent(List<ListOption> options, String current) =>
      options.any((o) => o.id == current)
          ? options
          : [...options, ListOption(id: current, label: prettyId(current))];

  Future<DateTime?> _pick(DateTime initial) async {
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (date == null || !mounted) return null;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null || !mounted) return null;
    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  Future<void> _pickStart() async {
    final picked = await _pick(_start);
    if (picked == null) return;
    setState(() {
      // Keep the job's length when the start moves, like Google Calendar.
      final length = _end.difference(_start);
      _start = picked;
      _end = picked.add(
        length.isNegative || length == Duration.zero
            ? const Duration(hours: 8)
            : length,
      );
      _dateError = null;
    });
  }

  Future<void> _pickEnd() async {
    final picked = await _pick(_end);
    if (picked == null) return;
    setState(() {
      _end = picked;
      _dateError = null;
    });
  }

  /// Whether this part of the form is on screen.
  bool _shows(JobSection s) => widget.section == null || widget.section == s;

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final datesShown = _shows(JobSection.schedule);
    if (datesShown && !_end.isAfter(_start)) {
      setState(() => _dateError = 'The end must be after the start.');
      return;
    }
    setState(() => _saving = true);
    final repo = ref.read(jobRepositoryProvider);
    final weather = ref.read(jobWeatherProvider);
    final addresses = [for (final a in _addresses) a.value];
    final settings =
        ref.read(settingsProvider).value ?? CompanySettings.defaults();
    String? opt(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    final claim = opt(_claim);
    final checklist = settings.checklistFor(_workType);
    String? newId;
    try {
      if (widget.job == null) {
        final id = newId = await repo.create(
          clientName: _client.text.trim(),
          addresses: addresses,
          claimNumber: claim,
          jobCategory: _category,
          workType: _workType,
          status: _status,
          startAt: _start,
          endAt: _end,
          checklist: checklist,
          clientPhone: opt(_phone),
          insuranceCarrier: opt(_carrier),
          adjusterName: opt(_adjuster),
          branch: opt(_branch),
          notes: opt(_notes),
        );
        // Runs in the background; saving never waits for the weather.
        unawaited(weather.recordFor(id, mainAddress(addresses)));
      } else {
        await repo.update(
          widget.job!.id,
          clientName: _client.text.trim(),
          addresses: addresses,
          claimNumber: claim,
          jobCategory: _category,
          workType: _workType,
          status: _status,
          // Leave the schedule alone when it isn't what is being edited.
          startAt: datesShown ? _start : widget.job!.startAt,
          endAt: datesShown ? _end : widget.job!.endAt,
          checklist: checklist,
          clientPhone: opt(_phone),
          insuranceCarrier: opt(_carrier),
          adjusterName: opt(_adjuster),
          branch: opt(_branch),
          notes: opt(_notes),
        );
      }
      if (mounted) Navigator.of(context).pop(newId);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not save: $e')));
    }
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete job?'),
        content: const Text('This removes the job from the schedule.'),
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
    if (ok != true || !mounted) return;
    await ref.read(jobRepositoryProvider).softDelete(widget.job!.id);
    if (mounted) Navigator.of(context).pop();
  }

  /// Starts the new row on the first label not used yet.
  void _addAddress() {
    final used = {for (final a in _addresses) a.choice};
    final label = addressLabels.firstWhere(
      (l) => !used.contains(l),
      orElse: () => '',
    );
    setState(() => _addresses.add(_blankAddress(label)));
  }

  void _removeAddress(int i) {
    final row = _addresses[i];
    setState(() => _addresses.removeAt(i));
    // Its text boxes are still on screen until this frame is done.
    WidgetsBinding.instance.addPostFrameCallback((_) => row.dispose());
  }

  List<Widget> _addressFields(int i, bool canEdit) {
    final row = _addresses[i];
    return [
      Row(
        key: ObjectKey(row),
        children: [
          Expanded(
            child: DropdownButtonFormField<String>(
              initialValue: row.choice,
              decoration: const InputDecoration(
                labelText: 'Address type',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final l in [...addressLabels, _AddressRow._other])
                  DropdownMenuItem(value: l, child: Text(l)),
              ],
              onChanged: canEdit
                  ? (v) => setState(() => row.choice = v ?? row.choice)
                  : null,
            ),
          ),
          if (canEdit && _addresses.length > 1)
            IconButton(
              tooltip: 'Remove address',
              icon: const Icon(Icons.close),
              onPressed: () => _removeAddress(i),
            ),
        ],
      ),
      if (row.isOther) ...[
        const SizedBox(height: 8),
        TextFormField(
          key: ValueKey(row.custom),
          controller: row.custom,
          enabled: canEdit,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            labelText: 'Label',
            hintText: 'Cottage, storage unit...',
            border: OutlineInputBorder(),
          ),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'Enter a label' : null,
        ),
      ],
      const SizedBox(height: 8),
      TextFormField(
        key: ValueKey(row.street),
        controller: row.street,
        enabled: canEdit,
        textCapitalization: TextCapitalization.words,
        textInputAction: TextInputAction.next,
        decoration: const InputDecoration(
          labelText: 'Street address',
          hintText: '12 Main St, Unit 4',
          border: OutlineInputBorder(),
        ),
        validator: (v) => (v == null || v.trim().isEmpty)
            ? 'Enter the street address'
            : null,
      ),
      const SizedBox(height: 8),
      TextFormField(
        key: ValueKey(row.city),
        controller: row.city,
        enabled: canEdit,
        textCapitalization: TextCapitalization.words,
        textInputAction: TextInputAction.next,
        decoration: const InputDecoration(
          labelText: 'City',
          border: OutlineInputBorder(),
        ),
        validator: (v) =>
            (v == null || v.trim().isEmpty) ? 'Enter the city' : null,
      ),
      const SizedBox(height: 8),
      Row(
        key: ValueKey(row.province),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: TextFormField(
              controller: row.province,
              enabled: canEdit,
              textCapitalization: TextCapitalization.characters,
              autocorrect: false,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Province or state',
                hintText: 'ON',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextFormField(
              controller: row.postal,
              enabled: canEdit,
              textCapitalization: TextCapitalization.characters,
              autocorrect: false,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Postal (optional)',
                hintText: 'L8P 1A1',
                border: OutlineInputBorder(),
              ),
            ),
          ),
        ],
      ),
    ];
  }

  Widget _dateTile(
    String label,
    IconData icon,
    DateTime value,
    VoidCallback? onTap,
  ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(label),
      subtitle: Text(DateFormat('EEE, MMM d, y • h:mm a').format(value)),
      enabled: onTap != null,
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final canManage =
        ref.watch(authControllerProvider).user?.role.canManageJobs ?? false;
    final settings =
        ref.watch(settingsProvider).value ?? CompanySettings.defaults();
    final canEdit = widget.job == null || canManage;
    final theme = Theme.of(context);
    final urgent = settings.isUrgent(_workType);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.section?.title ??
            (widget.job == null
                ? 'New job'
                : (canEdit ? 'Edit job' : 'Job details'))),
        actions: [
          if (widget.job != null && widget.section == null && canManage)
            IconButton(
              tooltip: 'Delete job',
              icon: const Icon(Icons.delete_outline),
              onPressed: _delete,
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        // Not a ListView: that drops fields scrolled off screen, and dropped
        // fields are skipped when the form is checked.
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (urgent && _shows(JobSection.overview))
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: emergencyColor.withValues(alpha: 0.1),
                    border: Border.all(color: emergencyColor),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.warning_amber_rounded, color: emergencyColor),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Emergency job. It is highlighted everywhere jobs are shown.',
                          style: TextStyle(
                            color: emergencyColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              if (_shows(JobSection.overview) || _shows(JobSection.client)) ...[
                TextFormField(
                  controller: _client,
                  enabled: canEdit,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Client name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Enter a client name' : null,
                ),
                const SizedBox(height: 16),
              ],
              if (_shows(JobSection.property)) ...[
                for (var i = 0; i < _addresses.length; i++) ...[
                  if (i > 0) const SizedBox(height: 16),
                  ..._addressFields(i, canEdit),
                ],
                if (canEdit)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: _addAddress,
                      icon: const Icon(Icons.add_location_alt_outlined),
                      label: const Text('Add another address'),
                    ),
                  ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _claim,
                  enabled: canEdit,
                  decoration: const InputDecoration(
                    labelText: 'Claim number (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              if (_shows(JobSection.client)) ...[
                TextFormField(
                  controller: _phone,
                  enabled: canEdit,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Client phone (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _carrier,
                  enabled: canEdit,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Insurance carrier (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _adjuster,
                  enabled: canEdit,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Adjuster name (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              if (_shows(JobSection.property)) ...[
                TextFormField(
                  controller: _branch,
                  enabled: canEdit,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Branch (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              if (_shows(JobSection.overview)) ...[
                DropdownButtonFormField<String>(
                  initialValue: _category,
                  decoration: const InputDecoration(
                    labelText: 'Job type',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final o in _withCurrent(settings.jobCategories, _category))
                      DropdownMenuItem(value: o.id, child: Text(o.label)),
                  ],
                  onChanged: canEdit
                      ? (v) => setState(() => _category = v ?? _category)
                      : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _workType,
                  decoration: const InputDecoration(
                    labelText: 'Work type',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final o in _withCurrent(settings.workTypes, _workType))
                      DropdownMenuItem(
                        value: o.id,
                        child: Row(
                          children: [
                            if (o.urgent) ...[
                              const Icon(Icons.warning_amber_rounded,
                                  size: 18, color: emergencyColor),
                              const SizedBox(width: 6),
                            ],
                            Text(o.label),
                          ],
                        ),
                      ),
                  ],
                  onChanged: canEdit
                      ? (v) => setState(() => _workType = v ?? _workType)
                      : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<JobStatus>(
                  initialValue: _status,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final s in JobStatus.values)
                      DropdownMenuItem(
                        value: s,
                        child: Row(
                          children: [
                            Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: s.color,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(s.label),
                          ],
                        ),
                      ),
                  ],
                  onChanged:
                      canEdit ? (v) => setState(() => _status = v ?? _status) : null,
                ),
                const SizedBox(height: 16),
              ],
              if (_shows(JobSection.notes)) ...[
                TextFormField(
                  controller: _notes,
                  enabled: canEdit,
                  minLines: 3,
                  maxLines: 8,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Notes (optional)',
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
              if (_shows(JobSection.schedule)) ...[
                const SizedBox(height: 8),
                _dateTile('Starts', Icons.event, _start,
                    canEdit ? _pickStart : null),
                _dateTile('Ends', Icons.event_available, _end,
                    canEdit ? _pickEnd : null),
                if (_dateError != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      _dateError!,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ),
              ],
              if (canEdit) ...[
                const SizedBox(height: 8),
                FilledButton(
                  onPressed: _saving ? null : _save,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: _saving
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(widget.job == null ? 'Create job' : 'Save changes'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

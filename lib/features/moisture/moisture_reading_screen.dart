import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../jobs/job_address.dart';
import '../jobs/job_repository.dart';
import '../photos/photo_repository.dart';
import '../rooms/room_repository.dart';
import '../settings/preferences.dart';
import 'moisture_repository.dart';
import 'weather_credit.dart';

/// Take a reading, or change one already taken ([existing]).
/// [sameSpotAs] starts with the room, spot, material and target of an earlier
/// reading, ready for today's number.
class MoistureReadingScreen extends ConsumerStatefulWidget {
  const MoistureReadingScreen({
    super.key,
    required this.jobId,
    this.existing,
    this.sameSpotAs,
  });

  final String jobId;
  final MoistureReading? existing;
  final MoistureReading? sameSpotAs;

  @override
  ConsumerState<MoistureReadingScreen> createState() =>
      _MoistureReadingScreenState();
}

class _MoistureReadingScreenState extends ConsumerState<MoistureReadingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _value = TextEditingController();
  final _target = TextEditingController();
  final _notes = TextEditingController();
  final _valueFocus = FocusNode();
  String _room = '', _spot = '', _material = '';
  String _unit = 'percent';
  bool _saving = false;

  /// Goes up to empty the "where exactly" box between readings.
  int _spotKey = 0;

  @override
  void initState() {
    super.initState();
    final r = widget.existing ?? widget.sameSpotAs;
    if (r != null) {
      _room = r.roomName ?? '';
      _spot = r.spot ?? '';
      _material = r.material ?? '';
      _unit = r.unit;
      if (r.dryTarget != null) _target.text = moistureNumber(r.dryTarget!);
    } else {
      // Whoever read last on this job most likely used the same meter.
      final last = ref.read(jobMoistureProvider(widget.jobId)).value;
      if (last != null && last.isNotEmpty) _unit = last.first.unit;
    }
    if (widget.existing case final e?) {
      _value.text = moistureNumber(e.value);
      _notes.text = e.notes ?? '';
    }
  }

  @override
  void dispose() {
    _value.dispose();
    _target.dispose();
    _notes.dispose();
    _valueFocus.dispose();
    super.dispose();
  }

  // Some keyboards type a comma for the decimal point.
  double? _number(String text) =>
      double.tryParse(text.trim().replaceAll('%', '').replaceAll(',', '.'));

  String? _opt(String text) => text.trim().isEmpty ? null : text.trim();

  Future<void> _save({bool another = false}) async {
    if (_saving || !_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final repo = ref.read(moistureRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);
    final by = ref.read(authControllerProvider).user?.displayName;
    final job = ref.read(jobProvider(widget.jobId)).value;
    final value = _number(_value.text)!;
    final target = _number(_target.text);
    try {
      if (widget.existing case final e?) {
        await repo.update(
          e.id,
          value: value,
          unit: _unit,
          roomName: _opt(_room),
          spot: _opt(_spot),
          material: _opt(_material),
          dryTarget: target,
          notes: _opt(_notes.text),
        );
      } else {
        final weather = job == null
            ? null
            : ref.read(weatherNowProvider(job.propertyAddress)).value;
        await repo.add(
          jobId: widget.jobId,
          value: value,
          unit: _unit,
          roomName: _opt(_room),
          spot: _opt(_spot),
          material: _opt(_material),
          dryTarget: target,
          notes: _opt(_notes.text),
          takenBy: by,
          weather: weather,
        );
        // Saving never waits for the weather. It is added when it arrives.
        if (weather == null) unawaited(repo.fillWeather(by));
      }
      if (!mounted) return;
      if (!another) {
        Navigator.of(context).pop();
        return;
      }
      setState(() {
        _saving = false;
        _spot = '';
        _spotKey++;
        _value.clear();
        _notes.clear();
      });
      _valueFocus.requestFocus();
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(
          content: Text('Reading saved'),
          duration: Duration(seconds: 2),
        ));
    } catch (e) {
      if (mounted) setState(() => _saving = false);
      messenger.showSnackBar(
        SnackBar(content: Text('Could not save the reading: $e')),
      );
    }
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete reading?'),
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
    await ref.read(moistureRepositoryProvider).softDelete(widget.existing!.id);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final e = widget.existing;
    final canDelete = e != null &&
        (ref.watch(authControllerProvider).user?.role.canManageJobs ?? false);
    final scanned = ref.watch(jobRoomsProvider(widget.jobId)).value ??
        const <Room>[];
    final past = ref.watch(jobMoistureProvider(widget.jobId)).value ??
        const <MoistureReading>[];
    // Scanned rooms first, then rooms used on photos and the usual ones.
    final rooms = {
      for (final r in scanned) r.name,
      for (final r in past) ?r.roomName,
      ...ref.watch(roomSuggestionsProvider(widget.jobId)),
    }.toList();
    final spots = {for (final r in past) ?r.spot}.toList();
    final materials = {
      for (final r in past) ?r.material,
      ...moistureMaterials,
    }.toList();
    const gap = SizedBox(height: 16);

    return Scaffold(
      appBar: AppBar(
        title: Text(e == null ? 'New reading' : 'Edit reading'),
        actions: [
          if (canDelete)
            IconButton(
              tooltip: 'Delete reading',
              icon: const Icon(Icons.delete_outline),
              onPressed: _delete,
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _value,
                      focusNode: _valueFocus,
                      autofocus: widget.sameSpotAs != null,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Reading',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) {
                        final n = _number(v ?? '');
                        if (n == null || n < 0) return 'Enter the number';
                        if (_unit == 'percent' && n > 100) {
                          return 'Over 100%';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: [
                      for (final u in moistureUnits.entries)
                        ButtonSegment(value: u.key, label: Text(u.value)),
                    ],
                    selected: {_unit},
                    onSelectionChanged: (s) => setState(() => _unit = s.first),
                  ),
                ],
              ),
              gap,
              _Suggest(
                label: 'Room',
                hint: 'Basement, Kitchen...',
                initial: _room,
                options: rooms,
                onChanged: (v) => _room = v,
              ),
              gap,
              _Suggest(
                key: ValueKey(_spotKey),
                label: 'Where exactly',
                hint: 'North wall, 6 in up',
                initial: _spot,
                options: spots,
                capitals: TextCapitalization.sentences,
                onChanged: (v) => _spot = v,
              ),
              gap,
              _Suggest(
                label: 'Material',
                hint: 'Drywall, Subfloor...',
                initial: _material,
                options: materials,
                onChanged: (v) => _material = v,
              ),
              gap,
              TextFormField(
                controller: _target,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Dry target (optional)',
                  helperText: 'Marked dry at this number or lower',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if ((v ?? '').trim().isEmpty) return null;
                  final n = _number(v!);
                  return n == null || n < 0 ? 'Enter a number' : null;
                },
              ),
              gap,
              TextFormField(
                controller: _notes,
                minLines: 2,
                maxLines: 6,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Note (optional)',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
              ),
              gap,
              _Automatic(jobId: widget.jobId, existing: e),
              gap,
              FilledButton(
                onPressed: _saving ? null : _save,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Text(e == null ? 'Save reading' : 'Save changes'),
                ),
              ),
              if (e == null) ...[
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: _saving ? null : () => _save(another: true),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Text('Save and take another'),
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

/// What the app puts on the reading by itself: when, who and the weather.
class _Automatic extends ConsumerWidget {
  const _Automatic({required this.jobId, this.existing});

  final String jobId;
  final MoistureReading? existing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final units = ref.watch(unitsProvider);
    final e = existing;
    final by = e == null
        ? ref.watch(authControllerProvider).user?.displayName
        : e.takenBy;
    final at = (e?.takenAt ?? DateTime.now()).toLocal();

    var shown = false;
    String weather;
    String text(double temp, double humidity, double dew) {
      shown = true;
      return '${units.temp(temp)}, ${humidity.round()}% humidity, '
          'dew point ${units.temp(dew)}';
    }

    if (e != null) {
      weather = e.weatherAt == null
          ? 'Not recorded'
          : text(e.weatherTempC!, e.weatherHumidity!, e.weatherDewPointC!);
    } else {
      final job = ref.watch(jobProvider(jobId)).value;
      if (job == null) {
        weather = 'Getting it...';
      } else if (!mainJobAddress(job.addresses).hasTown) {
        weather = 'Needs a city in the job address';
      } else {
        final now = ref.watch(weatherNowProvider(job.propertyAddress));
        final w = now.value;
        weather = w != null
            ? text(w.tempC, w.humidity, w.dewPointC)
            : now.isLoading
                ? 'Getting it...'
                : 'No signal. Added later if it comes back within the hour.';
      }
    }

    Widget line(String label, String value) => Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 80,
                child: Text(
                  label,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
              ),
              Expanded(child: Text(value)),
            ],
          ),
        );

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Added automatically', style: theme.textTheme.titleSmall),
            line('Date', DateFormat('EEE, MMM d, y, h:mm a').format(at)),
            if (by != null) line('Taken by', by),
            line('Outside', weather),
            if (shown) const WeatherCredit(),
          ],
        ),
      ),
    );
  }
}

/// A text box that offers [options] but takes anything.
class _Suggest extends StatelessWidget {
  const _Suggest({
    super.key,
    required this.label,
    required this.hint,
    required this.initial,
    required this.options,
    required this.onChanged,
    this.capitals = TextCapitalization.words,
  });

  final String label;
  final String hint;
  final String initial;
  final List<String> options;
  final ValueChanged<String> onChanged;
  final TextCapitalization capitals;

  @override
  Widget build(BuildContext context) => Autocomplete<String>(
        initialValue: TextEditingValue(text: initial),
        optionsBuilder: (value) {
          final q = value.text.trim().toLowerCase();
          return options.where((o) {
            final t = o.toLowerCase();
            return t != q && t.contains(q);
          });
        },
        onSelected: onChanged,
        fieldViewBuilder: (_, controller, focus, _) => TextField(
          controller: controller,
          focusNode: focus,
          textCapitalization: capitals,
          onChanged: onChanged,
          decoration: InputDecoration(
            labelText: label,
            hintText: hint,
            border: const OutlineInputBorder(),
          ),
        ),
      );
}

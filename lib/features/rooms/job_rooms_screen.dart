import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/units.dart';
import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../consent/homeowner_consent.dart';
import '../jobs/job_repository.dart';
import '../photos/photo_repository.dart' show defaultRooms;
import '../settings/preferences.dart';
import 'room_detail_screen.dart';
import 'room_geometry.dart';
import 'room_pdf.dart';
import 'room_repository.dart';
import 'room_scan_service.dart';

/// Rooms for one job: scan with LiDAR, or type in the measurements.
class JobRoomsScreen extends ConsumerStatefulWidget {
  const JobRoomsScreen({super.key, required this.jobId});

  final String jobId;

  @override
  ConsumerState<JobRoomsScreen> createState() => _JobRoomsScreenState();
}

class _JobRoomsScreenState extends ConsumerState<JobRoomsScreen> {
  final _scanner = RoomScanService();
  late final Future<bool> _supported = _scanner.isSupported();
  bool _scanning = false;
  bool _cancelled = false;
  String _status = '';

  void _snack(String text) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(text)));

  Future<void> _add() async {
    final supported = await _supported;
    if (!mounted) return;
    final choice = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              enabled: supported,
              leading: const Icon(Icons.view_in_ar),
              title: const Text('Scan with LiDAR'),
              subtitle: Text(supported
                  ? 'Walk around the room with your phone'
                  : 'Needs an iPhone or iPad with LiDAR'),
              onTap: () => Navigator.pop(ctx, 'scan'),
            ),
            ListTile(
              leading: const Icon(Icons.straighten),
              title: const Text('Type in measurements'),
              onTap: () => Navigator.pop(ctx, 'manual'),
            ),
          ],
        ),
      ),
    );
    if (choice == 'scan') await _scan();
    if (choice == 'manual') await _manual();
  }

  Future<void> _scan() async {
    final job = ref.read(jobProvider(widget.jobId)).value;
    if (job == null) return;
    if (!await ensureHomeownerConsent(context, ref, job) || !mounted) return;

    final name = await showDialog<String>(
      context: context,
      builder: (_) => const _NameDialog(),
    );
    if (name == null || !mounted) return;

    setState(() {
      _scanning = true;
      _cancelled = false;
      _status = '';
    });
    try {
      final result = await _scanner.scan(
        onStatus: (t) {
          if (mounted) setState(() => _status += '$t\n');
        },
      );
      if (!mounted || _cancelled) return;
      if (result == null || result.jsonPath == null) {
        _snack('The scan did not finish. Nothing was saved.');
        return;
      }

      RoomPlanModel? plan;
      try {
        plan = roomPlanFromScanJson(await _readFile(result.jsonPath!));
      } catch (_) {
        plan = null;
      }

      final id = await ref.read(roomRepositoryProvider).addScanned(
            jobId: widget.jobId,
            name: name,
            plan: plan,
            jsonPath: result.jsonPath,
            usdzPath: result.usdzPath,
          );
      if (!mounted) return;
      if (plan == null) {
        _snack("Scan saved, but a plan couldn't be built from it.");
      }
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => RoomDetailScreen(roomId: id)),
      );
    } catch (e) {
      if (mounted && !_cancelled) {
        _snack('Scan failed: $e');
      }
    } finally {
      if (mounted) setState(() => _scanning = false);
    }
  }

  Future<String> _readFile(String path) => File(path).readAsString();

  Future<void> _manual() async {
    final units = ref.read(unitsProvider);
    final r = await showDialog<_ManualRoom>(
      context: context,
      builder: (_) => _ManualDialog(units: units),
    );
    if (r == null) return;
    final id = await ref.read(roomRepositoryProvider).addManual(
          jobId: widget.jobId,
          name: r.name,
          lengthFt: r.length,
          widthFt: r.width,
          heightFt: r.height,
          doors: r.doors,
          windows: r.windows,
        );
    if (!mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => RoomDetailScreen(roomId: id)),
    );
  }

  Future<void> _exportPdf(Job job, List<Room> rooms) async {
    final user = ref.read(authControllerProvider).user;
    try {
      await shareJobRoomsPdf(
        job: job,
        rooms: rooms,
        companyName: user?.companyName ?? '',
      );
    } catch (e) {
      if (mounted) _snack('Could not make the PDF: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final job = ref.watch(jobProvider(widget.jobId)).value;
    final rooms =
        ref.watch(jobRoomsProvider(widget.jobId)).value ?? const <Room>[];
    final theme = Theme.of(context);
    final units = ref.watch(unitsProvider);
    final role = ref.watch(authControllerProvider).user?.role;
    final canManage = role?.canManageJobs ?? false;
    final canAdd = role?.canAddRooms ?? false;

    var floor = 0.0, wall = 0.0;
    for (final r in rooms) {
      floor += r.floorAreaSqFt ?? 0;
      wall += r.wallAreaSqFt ?? 0;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(job?.clientName ?? 'Rooms'),
        actions: [
          if (canManage && job != null && rooms.isNotEmpty)
            IconButton(
              tooltip: 'Export PDF',
              icon: const Icon(Icons.picture_as_pdf_outlined),
              onPressed: () => _exportPdf(job, rooms),
            ),
        ],
      ),
      body: _scanning
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  const Text('Scanning...'),
                  if (_status.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: SelectableText(_status,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall),
                    ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => setState(() {
                      _cancelled = true;
                      _scanning = false;
                    }),
                    child: const Text('Stop waiting'),
                  ),
                ],
              ),
            )
          : rooms.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      canAdd
                          ? 'No rooms yet. Scan a room with LiDAR or type in '
                              'its measurements.'
                          : 'No rooms yet.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.only(bottom: 96),
                  children: [
                    Card(
                      margin: const EdgeInsets.all(12),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _stat(theme, '${rooms.length}', 'rooms'),
                            _stat(theme, units.areaValue(floor).toStringAsFixed(0),
                                'floor ${units.areaLabel}'),
                            _stat(theme, units.areaValue(wall).toStringAsFixed(0),
                                'wall ${units.areaLabel}'),
                          ],
                        ),
                      ),
                    ),
                    for (final r in rooms)
                      ListTile(
                        leading: Icon(r.scanSource == 'lidar'
                            ? Icons.view_in_ar
                            : Icons.straighten),
                        title: Text(r.name),
                        subtitle: Text(
                          r.floorAreaSqFt == null
                              ? 'No plan'
                              : '${units.area(r.floorAreaSqFt!, decimals: units.metric ? 1 : 0)}'
                                  '${r.lengthFt != null && r.widthFt != null ? ' • ${units.length(r.lengthFt!)} x ${units.length(r.widthFt!)}' : ''}',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => RoomDetailScreen(roomId: r.id),
                          ),
                        ),
                      ),
                  ],
                ),
      floatingActionButton: _scanning || !canAdd
          ? null
          : FloatingActionButton.extended(
              onPressed: _add,
              icon: const Icon(Icons.add),
              label: const Text('Add room'),
            ),
    );
  }

  Widget _stat(ThemeData theme, String value, String label) => Column(
        children: [
          Text(value, style: theme.textTheme.headlineSmall),
          Text(label, style: theme.textTheme.bodySmall),
        ],
      );
}

class _NameDialog extends StatefulWidget {
  const _NameDialog();

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  final _c = TextEditingController();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Which room?'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _c,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Room name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              children: [
                for (final r in defaultRooms)
                  ActionChip(
                    label: Text(r),
                    onPressed: () => setState(() => _c.text = r),
                  ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(
            context,
            _c.text.trim().isEmpty ? 'Room' : _c.text.trim(),
          ),
          child: const Text('Start'),
        ),
      ],
    );
  }
}

class _ManualRoom {
  const _ManualRoom(
      this.name, this.length, this.width, this.height, this.doors, this.windows);
  final String name;
  final double length;
  final double width;
  final double height;
  final int doors;
  final int windows;
}

class _ManualDialog extends StatefulWidget {
  const _ManualDialog({required this.units});
  final Units units;

  @override
  State<_ManualDialog> createState() => _ManualDialogState();
}

class _ManualDialogState extends State<_ManualDialog> {
  final _name = TextEditingController();
  final _length = TextEditingController();
  final _width = TextEditingController();
  late final _height =
      TextEditingController(text: widget.units.metric ? '2.44' : '8');
  final _doors = TextEditingController(text: '1');
  final _windows = TextEditingController(text: '0');
  String? _error;

  @override
  void dispose() {
    for (final c in [_name, _length, _width, _height, _doors, _windows]) {
      c.dispose();
    }
    super.dispose();
  }

  Widget _field(TextEditingController c, String label) => TextField(
        controller: c,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      );

  void _save() {
    final l = widget.units.parseLength(_length.text);
    final w = widget.units.parseLength(_width.text);
    final h = widget.units.parseLength(_height.text);
    if (l == null || w == null || h == null || l <= 0 || w <= 0 || h <= 0) {
      setState(() => _error = 'Enter length, width and height in '
          '${widget.units.lengthName}.');
      return;
    }
    Navigator.pop(
      context,
      _ManualRoom(
        _name.text.trim().isEmpty ? 'Room' : _name.text.trim(),
        l,
        w,
        h,
        int.tryParse(_doors.text.trim()) ?? 0,
        int.tryParse(_windows.text.trim()) ?? 0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Room measurements'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _name,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Room name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            _field(_length, 'Length (${widget.units.lengthLabel})'),
            const SizedBox(height: 10),
            _field(_width, 'Width (${widget.units.lengthLabel})'),
            const SizedBox(height: 10),
            _field(_height, 'Ceiling height (${widget.units.lengthLabel})'),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: _field(_doors, 'Doors')),
                const SizedBox(width: 10),
                Expanded(child: _field(_windows, 'Windows')),
              ],
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
          ],
        ),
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

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../core/units.dart';
import '../auth/auth_controller.dart';
import '../settings/preferences.dart';
import 'room_3d_view.dart';
import 'room_geometry.dart';
import 'room_notes_card.dart';
import 'room_plan_painter.dart';
import 'room_repository.dart';
import 'voice_note_bar.dart';
import 'voice_note_recorder.dart';

/// One room: its 2D plan and material quantities.
class RoomDetailScreen extends ConsumerWidget {
  const RoomDetailScreen({super.key, required this.roomId});

  final String roomId;

  Future<void> _edit(BuildContext context, WidgetRef ref, Room room) async {
    final units = ref.read(unitsProvider);
    final name = TextEditingController(text: room.name);
    final cutBefore =
        room.cutHeightFt == null ? '' : units.lengthInput(room.cutHeightFt!);
    final cut = TextEditingController(text: cutBefore);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit room'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Room name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: cut,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText:
                    'Flood cut height in ${units.lengthName} (optional)',
                hintText: units.metric ? '0.6 or 1.2' : '2 or 4',
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    final newName = name.text.trim();
    // Left alone: keep the exact value instead of the rounded one shown.
    final newCut = cut.text == cutBefore
        ? room.cutHeightFt
        : units.parseLength(cut.text);
    name.dispose();
    cut.dispose();
    if (ok != true) return;
    await ref.read(roomRepositoryProvider).update(
          room.id,
          name: newName.isEmpty ? room.name : newName,
          cutHeightFt: (newCut != null && newCut > 0) ? newCut : null,
        );
  }

  Future<void> _delete(BuildContext context, WidgetRef ref, Room room) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete room?'),
        content: Text('Remove "${room.name}" from this job.'),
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
    if (ok != true) return;
    await ref.read(roomRepositoryProvider).softDelete(room.id);
    if (context.mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final room = ref.watch(roomProvider(roomId)).value;
    final theme = Theme.of(context);
    final canManage =
        ref.watch(authControllerProvider).user?.role.canManageJobs ?? false;

    if (room == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Room')),
        body: const Center(child: Text('This room no longer exists.')),
      );
    }

    final plan = RoomPlanModel.fromJsonString(room.planJson);
    final q = plan == null
        ? null
        : RoomQuantities.from(
            plan,
            doorCount: room.doorCount,
            windowCount: room.windowCount,
            cutHeightFt: room.cutHeightFt,
          );

    Widget row(String label, String value) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              Expanded(child: Text(label)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
        );
    final units = ref.watch(unitsProvider);
    String sf(double v) => units.area(v);
    String lf(double v) => units.run(v);

    return Scaffold(
      appBar: AppBar(
        title: Text(room.name),
        actions: [
          if (canManage) ...[
            IconButton(
              tooltip: 'Edit',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => _edit(context, ref, room),
            ),
            IconButton(
              tooltip: 'Delete',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _delete(context, ref, room),
            ),
          ],
        ],
      ),
      bottomNavigationBar:
          canManage && VoiceNoteRecorder.isSupported
              ? VoiceNoteBar(room: room)
              : null,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          RoomNotesCard(room: room, canEdit: canManage),
          if (plan == null)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  "The scan was saved, but a plan couldn't be built from it. "
                  'You can delete this room and type in the measurements '
                  'instead.',
                ),
              ),
            )
          else ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 4, 0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text('3D model',
                              style: theme.textTheme.titleMedium),
                        ),
                        IconButton(
                          tooltip: 'Full screen',
                          icon: const Icon(Icons.fullscreen),
                          onPressed: () => Navigator.of(context, rootNavigator: true).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  Room3DScreen(
                                plan: plan,
                                title: room.name,
                                units: units,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 300, child: Room3DView(plan: plan, units: units)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: AspectRatio(
                  aspectRatio: 1.35,
                  child: CustomPaint(
                    painter: RoomPlanPainter(
                      plan,
                      lineColor: theme.colorScheme.onSurface,
                      textColor: theme.colorScheme.onSurfaceVariant,
                      units: units,
                    ),
                  ),
                ),
              ),
            ),
            if (plan.approximate)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  "The walls didn't join up, so the outline is a box around "
                  'the scan. Check the sizes on site.',
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
            const SizedBox(height: 8),
            const Row(
              children: [
                _Legend(Color(0xFF8D6E63), 'Door'),
                SizedBox(width: 16),
                _Legend(Color(0xFF1E88E5), 'Window'),
                SizedBox(width: 16),
                _Legend(Color(0xFF9E9E9E), 'Opening'),
              ],
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Measurements', style: theme.textTheme.titleMedium),
                    const SizedBox(height: 4),
                    row(
                      'Size',
                      '${units.length(plan.extents.length)} x '
                          '${units.length(plan.extents.width)}',
                    ),
                    row('Ceiling height', units.length(plan.heightFt)),
                    const Divider(),
                    row('Floor', sf(q!.floorSf)),
                    row('Ceiling', sf(q.ceilingSf)),
                    row('Walls (net)', sf(q.netWallSf)),
                    row('Walls (gross)', sf(q.grossWallSf)),
                    row('Doors and windows', sf(q.openingsSf)),
                    row('Perimeter', lf(q.perimeterLf)),
                    row('Baseboard', lf(q.baseboardLf)),
                    row('Doors / windows', '${q.doors} / ${q.windows}'),
                    if (q.casingLf > 0 || q.openingCasingLf > 0) ...[
                      const Divider(),
                      if (q.doorCasingLf > 0)
                        row('Door casing', lf(q.doorCasingLf)),
                      if (q.windowCasingLf > 0)
                        row('Window casing', lf(q.windowCasingLf)),
                      if (q.casingLf > 0)
                        row('Total casing', lf(q.casingLf)),
                      if (q.openingCasingLf > 0)
                        row('Open doorways, if cased', lf(q.openingCasingLf)),
                      Text(
                        "This room's side of the wall only. Doors: both sides "
                        'and the top. Windows: all four sides.'
                        '${q.casingEstimated ? ' Estimated from typical door and window sizes.' : ''}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                    if (q.floodCutLf > 0) ...[
                      const Divider(),
                      row(
                        'Flood cut at ${units.length(room.cutHeightFt ?? 0)}',
                        '${lf(q.floodCutLf)}, ${sf(q.floodCutSf)}',
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (plan.openings.isNotEmpty) ...[
              const SizedBox(height: 12),
              _OpeningsCard(plan: plan, units: units),
            ],
            if (canManage && room.cutHeightFt == null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Tap the pencil to set a flood cut height.',
                  style: theme.textTheme.bodySmall,
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend(this.color, this.label);
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Container(width: 16, height: 5, color: color),
          const SizedBox(width: 6),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      );
}

/// Every door, window and opening with its size and perimeter.
class _OpeningsCard extends StatelessWidget {
  const _OpeningsCard({required this.plan, required this.units});

  final RoomPlanModel plan;
  final Units units;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    String lf(double v) => units.run(v);

    double perimeterOf(String type) => plan.openings
        .where((o) => o.type == type)
        .fold(0.0, (sum, o) => sum + o.perimeterFt);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Doors and windows', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            for (final (:name, opening: o) in plan.namedOpenings) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text(
                      'Width ${units.length(o.widthFt)}   '
                      'Height ${units.length(o.heightFt)}'
                      '${o.type == 'window' ? '   Sill ${units.length(o.sillFt)}' : ''}',
                    ),
                    Text(
                      'Perimeter ${lf(o.perimeterFt)}   '
                      'Casing ${lf(o.trimFt)}',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
            ],
            const SizedBox(height: 8),
            if (perimeterOf('door') > 0)
              Text('All doors, perimeter: ${lf(perimeterOf('door'))}'),
            if (perimeterOf('window') > 0)
              Text('All windows, perimeter: ${lf(perimeterOf('window'))}'),
            if (perimeterOf('opening') > 0)
              Text('All openings, perimeter: ${lf(perimeterOf('opening'))}'),
          ],
        ),
      ),
    );
  }
}

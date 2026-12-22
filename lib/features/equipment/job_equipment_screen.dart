import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../jobs/job_repository.dart';
import '../photos/photo_repository.dart';
import 'equipment_dialog.dart';
import 'equipment_repository.dart';

/// "1 day", "3 days"
String daysText(int n) => '$n day${n == 1 ? '' : 's'}';

/// Air movers, dehumidifiers and so on at one job, and for how long.
class JobEquipmentScreen extends ConsumerWidget {
  const JobEquipmentScreen({super.key, required this.jobId});

  final String jobId;

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final e = await showEquipmentDialog(
      context,
      rooms: ref.read(roomSuggestionsProvider(jobId)),
    );
    if (e == null) return;
    await ref.read(equipmentRepositoryProvider).add(
          jobId: jobId,
          kind: e.kind,
          count: e.count,
          placedAt: e.placedAt,
          label: e.label,
          roomName: e.room,
          notes: e.notes,
          placedBy: ref.read(authControllerProvider).user?.displayName,
        );
  }

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    EquipmentLog log,
  ) async {
    final repo = ref.read(equipmentRepositoryProvider);
    final e = await showEquipmentDialog(
      context,
      existing: log,
      rooms: ref.read(roomSuggestionsProvider(jobId)),
      canDelete:
          ref.read(authControllerProvider).user?.role.canManageJobs ?? false,
    );
    if (e == null) return;
    if (e.delete) {
      await repo.softDelete(log.id);
      return;
    }
    await repo.update(
      log.id,
      kind: e.kind,
      placedAt: e.placedAt,
      removedAt: e.removedAt,
      label: e.label,
      roomName: e.room,
      notes: e.notes,
    );
  }

  Future<void> _pickUpAll(
    BuildContext context,
    WidgetRef ref,
    List<EquipmentLog> out,
  ) async {
    final repo = ref.read(equipmentRepositoryProvider);
    final by = ref.read(authControllerProvider).user?.displayName;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Pick up everything?'),
        content: Text('${out.length} still on site will be marked as picked up '
            'now.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Pick up all'),
          ),
        ],
      ),
    );
    if (ok == true) await repo.pickUp([for (final e in out) e.id], by: by);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final job = ref.watch(jobProvider(jobId)).value;
    final all = ref.watch(jobEquipmentProvider(jobId)).value ??
        const <EquipmentLog>[];
    final now = DateTime.now();
    final out = [for (final e in all) if (e.removedAt == null) e];
    final gone = [for (final e in all) if (e.removedAt != null) e];
    final format = DateFormat('MMM d, h:mm a');

    Widget tile(EquipmentLog e) => ListTile(
          title: Text([
            equipmentLabel(e.kind),
            if (e.label != null) e.label!,
          ].join(' • ')),
          subtitle: Text([
            if (e.roomName != null) e.roomName!,
            'Placed ${format.format(e.placedAt.toLocal())}'
                '${e.placedBy == null ? '' : ' by ${e.placedBy}'}',
            if (e.removedAt != null)
              'Picked up ${format.format(e.removedAt!.toLocal())}'
                  '${e.removedBy == null ? '' : ' by ${e.removedBy}'}',
            if (e.notes != null) e.notes!,
          ].join('\n')),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(daysText(equipmentDays(e, now)),
                  style: theme.textTheme.titleSmall),
              if (e.removedAt == null)
                InkWell(
                  onTap: () => ref.read(equipmentRepositoryProvider).pickUp(
                    [e.id],
                    by: ref.read(authControllerProvider).user?.displayName,
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                    child: Text('Pick up',
                        style: TextStyle(color: theme.colorScheme.primary)),
                  ),
                ),
            ],
          ),
          onTap: () => _edit(context, ref, e),
        );

    Widget group(String title, List<EquipmentLog> list, {Widget? action}) =>
        Card(
          margin: const EdgeInsets.only(bottom: 12),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text('$title (${list.length})',
                          style: theme.textTheme.titleMedium),
                    ),
                    ?action,
                  ],
                ),
              ),
              for (final e in list) tile(e),
            ],
          ),
        );

    return Scaffold(
      appBar: AppBar(
        title: Text(job == null ? 'Equipment' : '${job.clientName} equipment'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _add(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Add equipment'),
      ),
      body: all.isEmpty
          ? const Center(child: Text('No equipment on this job yet.'))
          : ListView(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 96),
              children: [
                Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final t in equipmentTotals(all, now))
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text('${t.units} '
                                      '${equipmentLabel(t.kind, t.units).toLowerCase()}'),
                                ),
                                Text('${daysText(t.days)} total'),
                              ],
                            ),
                          ),
                        const SizedBox(height: 6),
                        Text(
                          'Each started 24 hours on site counts as one day.',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
                if (out.isNotEmpty)
                  group(
                    'On site',
                    out,
                    action: TextButton(
                      onPressed: () => _pickUpAll(context, ref, out),
                      child: const Text('Pick up all'),
                    ),
                  ),
                if (gone.isNotEmpty) group('Picked up', gone),
              ],
            ),
    );
  }
}

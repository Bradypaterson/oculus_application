import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/auth_controller.dart';
import '../users/user_admin_repository.dart';
import 'crew_repository.dart';

/// Who is on this job. Owners and managers can change the crew.
class JobCrewSection extends ConsumerWidget {
  const JobCrewSection({super.key, required this.jobId});

  final String jobId;

  Future<void> _assign(BuildContext context, WidgetRef ref) async {
    final current = ref.read(jobCrewProvider(jobId)).value ?? const [];
    final result = await showDialog<List<TeamMember>>(
      context: context,
      builder: (_) => _CrewPickerDialog(
        selectedIds: {for (final a in current) a.userId},
      ),
    );
    if (result == null) return;

    // Keep anyone already assigned who is no longer in the team list
    // (for example a deactivated account), so nothing is dropped silently.
    final listedIds = ref
            .read(assignableMembersProvider)
            .value
            ?.map((m) => m.id)
            .toSet() ??
        <String>{};
    final crew = <({String id, String name})>[
      for (final m in result) (id: m.id, name: m.displayName),
      for (final a in current)
        if (!listedIds.contains(a.userId))
          (id: a.userId, name: a.displayName),
    ];
    await ref.read(crewRepositoryProvider).setCrew(jobId, crew);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final me = ref.watch(authControllerProvider).user;
    final canManage = me?.role.canManageJobs ?? false;
    final crew = ref.watch(jobCrewProvider(jobId)).value ?? const [];

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.groups_outlined),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    crew.isEmpty ? 'Crew' : 'Crew (${crew.length})',
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                if (canManage)
                  FilledButton.tonalIcon(
                    onPressed: () => _assign(context, ref),
                    icon: const Icon(Icons.person_add_alt_1_outlined),
                    label: Text(crew.isEmpty ? 'Assign' : 'Edit crew'),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            if (crew.isEmpty)
              Text(
                canManage
                    ? 'No one is assigned yet.'
                    : 'No one is assigned to this job yet.',
                style: theme.textTheme.bodyMedium,
              )
            else
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final a in crew)
                    Chip(
                      avatar: const Icon(Icons.person, size: 16),
                      label: Text(
                        a.userId == me?.id ? '${a.displayName} (you)' : a.displayName,
                      ),
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _CrewPickerDialog extends ConsumerStatefulWidget {
  const _CrewPickerDialog({required this.selectedIds});

  final Set<String> selectedIds;

  @override
  ConsumerState<_CrewPickerDialog> createState() => _CrewPickerDialogState();
}

class _CrewPickerDialogState extends ConsumerState<_CrewPickerDialog> {
  late final Set<String> _selected = {...widget.selectedIds};

  @override
  Widget build(BuildContext context) {
    final members = ref.watch(assignableMembersProvider);

    return AlertDialog(
      title: const Text('Assign crew'),
      content: SizedBox(
        width: double.maxFinite,
        child: members.when(
          loading: () => const SizedBox(
            height: 80,
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => Text('$e'),
          data: (list) => list.isEmpty
              ? const Text('There are no people in your company yet.')
              : ListView(
                  shrinkWrap: true,
                  children: [
                    for (final m in list)
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        value: _selected.contains(m.id),
                        title: Text(m.displayName),
                        subtitle: Text(m.role.label),
                        onChanged: (v) => setState(() {
                          if (v == true) {
                            _selected.add(m.id);
                          } else {
                            _selected.remove(m.id);
                          }
                        }),
                      ),
                  ],
                ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: members.hasValue
              ? () => Navigator.pop(
                    context,
                    [
                      for (final m in members.value!)
                        if (_selected.contains(m.id)) m,
                    ],
                  )
              : null,
          child: const Text('Save'),
        ),
      ],
    );
  }
}

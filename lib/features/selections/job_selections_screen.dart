import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../jobs/job_repository.dart';
import 'selection_form_screen.dart';
import 'selection_repository.dart';

/// Materials the customer picked on one job, grouped by type. Owners and
/// managers add and change them; employees can look.
class JobSelectionsScreen extends ConsumerWidget {
  const JobSelectionsScreen({super.key, required this.jobId});

  final String jobId;

  void _open(BuildContext context, [CustomerSelection? selection]) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            SelectionFormScreen(jobId: jobId, selection: selection),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final job = ref.watch(jobProvider(jobId)).value;
    final canEdit =
        ref.watch(authControllerProvider).user?.role.canManageJobs ?? false;
    final all = ref.watch(jobSelectionsProvider(jobId)).value ??
        const <CustomerSelection>[];
    final theme = Theme.of(context);

    Widget tile(CustomerSelection s) {
      final color = [
        if (s.colorName != null) s.colorName!,
        if (s.colorCode != null) s.colorCode!,
      ].join(' ');
      final title = [
        if (s.brand != null) s.brand!,
        if (s.product != null) s.product!,
      ].join(' ');
      final lines = [
        if (title.isNotEmpty && color.isNotEmpty) 'Color: $color',
        if (s.finish != null) 'Finish: ${s.finish}',
        if (s.quantity != null) 'Quantity: ${s.quantity}',
        if (s.notes != null) s.notes!,
        if (s.recordedBy != null) 'Recorded by ${s.recordedBy}',
      ];
      return ListTile(
        title: Text([
          title.isNotEmpty ? title : color,
          if (s.roomName != null) s.roomName!,
        ].join(' • ')),
        subtitle: lines.isEmpty ? null : Text(lines.join('\n')),
        trailing: canEdit ? const Icon(Icons.edit_outlined) : null,
        onTap: canEdit ? () => _open(context, s) : null,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(job == null ? 'Selections' : '${job.clientName} selections'),
      ),
      body: all.isEmpty
          ? const Center(child: Text('No customer selections yet.'))
          : ListView(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 96),
              children: [
                for (final e in selectionKinds.entries)
                  if (all.any((s) => s.kind == e.key))
                    Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                            child: Text(e.value,
                                style: theme.textTheme.titleMedium),
                          ),
                          for (final s in all.where((s) => s.kind == e.key))
                            tile(s),
                        ],
                      ),
                    ),
              ],
            ),
      floatingActionButton: canEdit
          ? FloatingActionButton.extended(
              onPressed: () => _open(context),
              icon: const Icon(Icons.add),
              label: const Text('Add selection'),
            )
          : null,
    );
  }
}

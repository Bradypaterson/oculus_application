import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../jobs/job_status.dart';
import '../settings/company_settings.dart';
import '../settings/settings_repository.dart';
import '../photos/photo_capture.dart';
import '../photos/photo_repository.dart';
import 'checklist_repository.dart';

/// The checklist for one job. Tap a step to complete it. Steps marked
/// "note required" ask for a note first. Long-press a step to add or edit a note.
class JobChecklistScreen extends ConsumerStatefulWidget {
  const JobChecklistScreen({super.key, required this.job});

  final Job job;

  @override
  ConsumerState<JobChecklistScreen> createState() => _JobChecklistScreenState();
}

class _JobChecklistScreenState extends ConsumerState<JobChecklistScreen> {
  late final Stream<List<ChecklistItem>> _stream =
      ref.read(checklistRepositoryProvider).watchItems(widget.job.id);

  Future<void> _toggle(ChecklistItem item) async {
    final repo = ref.read(checklistRepositoryProvider);
    final user = ref.read(authControllerProvider).user!;

    if (item.completedAt != null) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Mark as not done?'),
          content: Text(item.title),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Mark not done'),
            ),
          ],
        ),
      );
      if (ok == true) await repo.uncomplete(item.id);
      return;
    }

    String? note;
    if (item.proof == ProofType.note.dbValue) {
      note = await _askNote(item.title, requiredNote: true, initial: item.note);
      if (note == null) return;
    }
    String? photoId;
    if (item.proof == ProofType.photo.dbValue) {
      final path = await pickPhotoPath(context);
      if (path == null || !mounted) return;
      photoId = await ref.read(photoRepositoryProvider).addFromFile(
            widget.job.id,
            path,
            category: 'during',
            caption: item.title,
            takenBy: user.displayName,
          );
    }
    await repo.complete(item.id,
        by: user.displayName, note: note, photoId: photoId);
  }

  Future<void> _editNote(ChecklistItem item) async {
    final note = await _askNote(
      item.title,
      requiredNote: false,
      initial: item.note,
    );
    if (note == null) return;
    await ref
        .read(checklistRepositoryProvider)
        .setNote(item.id, note.isEmpty ? null : note);
  }

  Future<String?> _askNote(
    String title, {
    required bool requiredNote,
    String? initial,
  }) {
    return showDialog<String>(
      context: context,
      builder: (_) => _NoteDialog(
        title: title,
        requiredNote: requiredNote,
        initial: initial,
      ),
    );
  }

  Future<void> _addItem() async {
    final items = await _stream.first;
    if (!mounted) return;
    final sections = <String>[];
    for (final i in items) {
      if (i.section.isNotEmpty && !sections.contains(i.section)) {
        sections.add(i.section);
      }
    }
    final result = await showDialog<_NewItem>(
      context: context,
      builder: (_) => _AddItemDialog(sections: sections),
    );
    if (result == null) return;
    await ref.read(checklistRepositoryProvider).addItem(
          widget.job.id,
          templateKey: widget.job.lossType,
          title: result.title,
          section: result.section,
          critical: result.critical,
          proof: result.proof,
        );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settings =
        ref.watch(settingsProvider).value ?? CompanySettings.defaults();
    final user = ref.watch(authControllerProvider).user!;
    final urgent = settings.isUrgent(widget.job.lossType);

    return Scaffold(
      appBar: AppBar(title: const Text('Checklist')),
      body: StreamBuilder<List<ChecklistItem>>(
        stream: _stream,
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = snap.data!;
          final done = items.where((i) => i.completedAt != null).length;
          final criticalOpen =
              items.where((i) => i.isCritical && i.completedAt == null).length;

          final rows = <Widget>[];
          String? lastSection;
          for (final item in items) {
            if (item.section.isNotEmpty && item.section != lastSection) {
              rows.add(Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                child: Text(
                  item.section.toUpperCase(),
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ));
            }
            lastSection = item.section;
            rows.add(_ItemTile(
              item: item,
              onTap: () => _toggle(item),
              onLongPress: () => _editNote(item),
            ));
          }

          return ListView(
            padding: const EdgeInsets.only(bottom: 96),
            children: [
              if (urgent)
                Container(
                  width: double.infinity,
                  color: emergencyColor,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: const Row(
                    children: [
                      Icon(Icons.warning_amber_rounded, color: Colors.white),
                      SizedBox(width: 8),
                      Text(
                        'EMERGENCY JOB',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.job.clientName,
                        style: theme.textTheme.titleLarge),
                    Text(widget.job.propertyAddress),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: items.isEmpty ? 0 : done / items.length,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      items.isEmpty
                          ? 'No steps on this checklist yet.'
                          : '$done of ${items.length} done '
                              '(${(done * 100 / items.length).round()}%)'
                              '${criticalOpen > 0 ? ' • $criticalOpen critical left' : ''}',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              ...rows,
            ],
          );
        },
      ),
      floatingActionButton: user.role.canManageJobs
          ? FloatingActionButton.extended(
              onPressed: _addItem,
              icon: const Icon(Icons.add),
              label: const Text('Add step'),
            )
          : null,
    );
  }
}

class _ItemTile extends StatelessWidget {
  const _ItemTile({
    required this.item,
    required this.onTap,
    required this.onLongPress,
  });

  final ChecklistItem item;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final done = item.completedAt != null;

    final lines = <String>[];
    if (done) {
      lines.add(
        'Done by ${item.completedBy ?? 'unknown'} • '
        '${DateFormat('MMM d, h:mm a').format(item.completedAt!)}',
      );
    } else if (item.proof == ProofType.note.dbValue) {
      lines.add('A note is required');
    } else if (item.proof == ProofType.photo.dbValue) {
      lines.add('A photo is required');
    }
    if (done && item.proofPhotoId != null) lines.add('Photo attached');
    if (item.note != null && item.note!.isNotEmpty) {
      lines.add('Note: ${item.note}');
    }

    return ListTile(
      onTap: onTap,
      onLongPress: onLongPress,
      leading: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: done ? Colors.green : null,
          border: Border.all(
            color: done
                ? Colors.green
                : (item.isCritical ? emergencyColor : theme.dividerColor),
            width: 2,
          ),
        ),
        child: done
            ? const Icon(Icons.check, size: 18, color: Colors.white)
            : null,
      ),
      title: Text(
        item.title,
        style: done
            ? TextStyle(
                decoration: TextDecoration.lineThrough,
                color: theme.disabledColor,
              )
            : null,
      ),
      subtitle: lines.isEmpty ? null : Text(lines.join('\n')),
      isThreeLine: lines.length > 1,
      trailing: item.isCritical && !done
          ? const Text(
              'CRITICAL',
              style: TextStyle(
                color: emergencyColor,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            )
          : null,
    );
  }
}

class _NoteDialog extends StatefulWidget {
  const _NoteDialog({
    required this.title,
    required this.requiredNote,
    this.initial,
  });

  final String title;
  final bool requiredNote;
  final String? initial;

  @override
  State<_NoteDialog> createState() => _NoteDialogState();
}

class _NoteDialogState extends State<_NoteDialog> {
  late final TextEditingController _c =
      TextEditingController(text: widget.initial ?? '');
  String? _error;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _c.text.trim();
    if (widget.requiredNote && text.isEmpty) {
      setState(() => _error = 'A note is required for this step.');
      return;
    }
    Navigator.pop(context, text);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _c,
        autofocus: true,
        minLines: 2,
        maxLines: 5,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(
          labelText: widget.requiredNote ? 'Note (required)' : 'Note',
          errorText: _error,
          border: const OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(widget.requiredNote ? 'Complete step' : 'Save note'),
        ),
      ],
    );
  }
}

class _NewItem {
  const _NewItem(this.title, this.section, this.critical, this.proof);
  final String title;
  final String section;
  final bool critical;
  final ProofType proof;
}

class _AddItemDialog extends StatefulWidget {
  const _AddItemDialog({required this.sections});
  final List<String> sections;

  @override
  State<_AddItemDialog> createState() => _AddItemDialogState();
}

class _AddItemDialogState extends State<_AddItemDialog> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  late final TextEditingController _section =
      TextEditingController(text: widget.sections.isEmpty ? '' : widget.sections.last);
  bool _critical = false;
  ProofType _proof = ProofType.none;

  @override
  void dispose() {
    _title.dispose();
    _section.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add a step to this job'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _title,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Step',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Enter the step' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _section,
                decoration: const InputDecoration(
                  labelText: 'Section (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<ProofType>(
                initialValue: _proof,
                decoration: const InputDecoration(
                  labelText: 'Proof',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final p in ProofType.values)
                    DropdownMenuItem(value: p, child: Text(p.label)),
                ],
                onChanged: (p) => setState(() => _proof = p ?? _proof),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Critical step'),
                value: _critical,
                onChanged: (v) => setState(() => _critical = v),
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
          onPressed: () {
            if (!_formKey.currentState!.validate()) return;
            Navigator.pop(
              context,
              _NewItem(_title.text.trim(), _section.text.trim(), _critical, _proof),
            );
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}

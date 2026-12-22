import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/auth_controller.dart';
import '../auth/change_password_dialog.dart';
import '../auth/profile_screen.dart';
import '../auth/user_avatar.dart';
import '../jobs/job_status.dart';
import 'company_settings.dart';
import 'form_settings_card.dart';
import 'pay_settings_card.dart';
import 'preference_cards.dart';
import 'settings_repository.dart';

/// Everyone: profile, password, units and notifications.
///
/// OWNERS ONLY, below that: the company's lists: job types, work types, and the
/// checklist steps for each work type. Changes apply to NEW jobs; existing jobs
/// keep the checklist they already have.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canEditLists =
        ref.watch(authControllerProvider).user?.role.canEditSettings ?? false;
    if (!canEditLists) {
      return Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: const [_AccountCard(), UnitsCard(), NotificationsCard()],
        ),
      );
    }
    final settings = ref.watch(settingsProvider);
    return settings.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const _AccountCard(),
            const UnitsCard(),
            const NotificationsCard(),
            Text('$e'),
          ],
        ),
      ),
      data: (s) => _SettingsEditor(key: ObjectKey(s), initial: s),
    );
  }
}

/// Who is signed in, and changing their own password.
class _AccountCard extends ConsumerWidget {
  const _AccountCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).user;
    if (user == null) return const SizedBox.shrink();
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            ListTile(
              leading: UserAvatar(user: user),
              title: Text(user.displayName),
              subtitle: Text(user.signInName),
            ),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Profile'),
              subtitle: const Text('Photo, name, phone and email'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.key_outlined),
              title: const Text('Change password'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => showDialog<void>(
                context: context,
                builder: (_) => const ChangePasswordDialog(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsEditor extends ConsumerStatefulWidget {
  const _SettingsEditor({super.key, required this.initial});
  final CompanySettings initial;

  @override
  ConsumerState<_SettingsEditor> createState() => _SettingsEditorState();
}

class _SettingsEditorState extends ConsumerState<_SettingsEditor> {
  late CompanySettings _draft = widget.initial;
  late String _checkType = widget.initial.workTypes.first.id;
  bool _dirty = false;
  bool _saving = false;

  void _change(CompanySettings next) {
    setState(() {
      _draft = next;
      _dirty = true;
      if (!_draft.workTypes.any((w) => w.id == _checkType)) {
        _checkType = _draft.workTypes.first.id;
      }
    });
  }

  String _newId(String label) {
    final slug = label
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    return '${slug.isEmpty ? 'item' : slug}_'
        '${DateTime.now().millisecondsSinceEpoch.toRadixString(36)}';
  }

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _saving = true);
    try {
      await ref.read(settingsProvider.notifier).save(_draft);
      messenger.showSnackBar(const SnackBar(content: Text('Settings saved')));
    } on SettingsException catch (e) {
      if (mounted) setState(() => _saving = false);
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  Future<void> _reset() async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset to defaults?'),
        content: const Text(
          'This replaces all your job types, work types and checklist steps '
          'with the built-in defaults. Existing jobs keep their checklists, '
          'and pay periods and form wording stay the same.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await ref.read(settingsProvider.notifier).resetToDefaults();
      messenger.showSnackBar(const SnackBar(content: Text('Defaults restored')));
    } on SettingsException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  // --- option lists (job types / work types) --------------------------------

  Future<void> _editOption(
    List<ListOption> list,
    int? index,
    bool allowUrgent,
    void Function(List<ListOption>) onChanged,
  ) async {
    final result = await showDialog<ListOption>(
      context: context,
      builder: (_) => _OptionDialog(
        initial: index == null ? null : list[index],
        allowUrgent: allowUrgent,
      ),
    );
    if (result == null) return;
    final next = [...list];
    if (index == null) {
      next.add(ListOption(
        id: _newId(result.label),
        label: result.label,
        urgent: result.urgent,
      ));
    } else {
      next[index] = list[index].copyWith(
        label: result.label,
        urgent: result.urgent,
      );
    }
    onChanged(next);
  }

  Future<void> _deleteOption(
    List<ListOption> list,
    int index,
    void Function(List<ListOption>) onChanged,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Remove "${list[index].label}"?'),
        content: const Text(
          'Existing jobs keep it. It just won\'t be offered for new jobs.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    onChanged([...list]..removeAt(index));
  }

  Widget _optionsCard({
    required String title,
    required String hint,
    required List<ListOption> options,
    required bool allowUrgent,
    required void Function(List<ListOption>) onChanged,
  }) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 2),
            Text(hint, style: theme.textTheme.bodySmall),
            ReorderableListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              buildDefaultDragHandles: false,
              onReorder: (oldIndex, newIndex) {
                if (newIndex > oldIndex) newIndex -= 1;
                final next = [...options];
                next.insert(newIndex, next.removeAt(oldIndex));
                onChanged(next);
              },
              children: [
                for (var i = 0; i < options.length; i++)
                  ListTile(
                    key: ValueKey(options[i].id),
                    contentPadding: EdgeInsets.zero,
                    leading: options[i].urgent
                        ? const Icon(Icons.warning_amber_rounded,
                            color: emergencyColor)
                        : null,
                    title: Text(options[i].label),
                    subtitle: options[i].urgent
                        ? const Text('Highlighted as urgent everywhere')
                        : null,
                    onTap: () =>
                        _editOption(options, i, allowUrgent, onChanged),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Remove',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: options.length > 1
                              ? () => _deleteOption(options, i, onChanged)
                              : null,
                        ),
                        ReorderableDragStartListener(
                          index: i,
                          child: const Padding(
                            padding: EdgeInsets.all(8),
                            child: Icon(Icons.drag_handle),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            TextButton.icon(
              onPressed: () => _editOption(options, null, allowUrgent, onChanged),
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  // --- checklist template ---------------------------------------------------

  List<TemplateItem> get _items => _draft.checklists[_checkType] ?? const [];

  void _setItems(List<TemplateItem> items) {
    _change(_draft.copyWith(checklists: {..._draft.checklists, _checkType: items}));
  }

  Future<void> _editItem(int? index) async {
    final sections = <String>[];
    for (final i in _items) {
      if (i.section.isNotEmpty && !sections.contains(i.section)) {
        sections.add(i.section);
      }
    }
    final result = await showDialog<TemplateItem>(
      context: context,
      builder: (_) => _ItemDialog(
        initial: index == null ? null : _items[index],
        sections: sections,
      ),
    );
    if (result == null) return;
    final next = [..._items];
    if (index == null) {
      next.add(TemplateItem(
        id: _newId(result.title),
        section: result.section,
        title: result.title,
        critical: result.critical,
        proof: result.proof,
      ));
    } else {
      next[index] = _items[index].copyWith(
        section: result.section,
        title: result.title,
        critical: result.critical,
        proof: result.proof,
      );
    }
    _setItems(next);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = _items;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        actions: [
          TextButton(
            onPressed: (_dirty && !_saving) ? _save : null,
            child: _saving
                ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Save'),
          ),
          PopupMenuButton<String>(
            onSelected: (v) {
              if (v == 'reset') _reset();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'reset', child: Text('Reset to defaults')),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _AccountCard(),
          const UnitsCard(),
          const NotificationsCard(),
          PaySettingsCard(
            schedule: _draft.pay,
            onChanged: (v) => _change(_draft.copyWith(pay: v)),
          ),
          FormSettingsCard(
            forms: _draft.forms,
            onChanged: (v) => _change(_draft.copyWith(forms: v)),
          ),
          Text('Company lists', style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(
            'Changes apply to new jobs. '
            'Jobs that already exist keep the checklist they have.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          _optionsCard(
            title: 'Job types',
            hint: 'The first choice when creating a job, e.g. Residential or Industrial.',
            options: _draft.jobCategories,
            allowUrgent: false,
            onChanged: (v) => _change(_draft.copyWith(jobCategories: v)),
          ),
          _optionsCard(
            title: 'Work types',
            hint:
                'What the job involves. Mark one as urgent to highlight those jobs everywhere.',
            options: _draft.workTypes,
            allowUrgent: true,
            onChanged: (v) {
              final keep = {for (final o in v) o.id};
              final checks = {
                for (final e in _draft.checklists.entries)
                  if (keep.contains(e.key)) e.key: e.value,
              };
              _change(_draft.copyWith(workTypes: v, checklists: checks));
            },
          ),
          Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Checklist steps', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(
                    'The steps a new job of this work type starts with.',
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    key: ValueKey('$_checkType-${_draft.workTypes.length}'),
                    initialValue: _checkType,
                    decoration: const InputDecoration(
                      labelText: 'Work type',
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      for (final w in _draft.workTypes)
                        DropdownMenuItem(value: w.id, child: Text(w.label)),
                    ],
                    onChanged: (v) =>
                        setState(() => _checkType = v ?? _checkType),
                  ),
                  if (items.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Text('No steps yet. Add the first one below.'),
                    ),
                  ReorderableListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    buildDefaultDragHandles: false,
                    onReorder: (oldIndex, newIndex) {
                      if (newIndex > oldIndex) newIndex -= 1;
                      final next = [...items];
                      next.insert(newIndex, next.removeAt(oldIndex));
                      _setItems(next);
                    },
                    children: [
                      for (var i = 0; i < items.length; i++)
                        ListTile(
                          key: ValueKey(items[i].id),
                          contentPadding: EdgeInsets.zero,
                          title: Text(items[i].title),
                          subtitle: Text([
                            if (items[i].section.isNotEmpty) items[i].section,
                            if (items[i].critical) 'Critical',
                            if (items[i].proof != ProofType.none)
                              items[i].proof.label,
                          ].join(' • ')),
                          onTap: () => _editItem(i),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: 'Remove',
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () =>
                                    _setItems([...items]..removeAt(i)),
                              ),
                              ReorderableDragStartListener(
                                index: i,
                                child: const Padding(
                                  padding: EdgeInsets.all(8),
                                  child: Icon(Icons.drag_handle),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  TextButton.icon(
                    onPressed: () => _editItem(null),
                    icon: const Icon(Icons.add),
                    label: const Text('Add step'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OptionDialog extends StatefulWidget {
  const _OptionDialog({this.initial, required this.allowUrgent});
  final ListOption? initial;
  final bool allowUrgent;

  @override
  State<_OptionDialog> createState() => _OptionDialogState();
}

class _OptionDialogState extends State<_OptionDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _label =
      TextEditingController(text: widget.initial?.label ?? '');
  late bool _urgent = widget.initial?.urgent ?? false;

  @override
  void dispose() {
    _label.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.initial == null ? 'Add' : 'Edit'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _label,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Enter a name' : null,
            ),
            if (widget.allowUrgent)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Urgent'),
                subtitle: const Text('Highlight these jobs everywhere'),
                value: _urgent,
                onChanged: (v) => setState(() => _urgent = v),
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
          onPressed: () {
            if (!_formKey.currentState!.validate()) return;
            Navigator.pop(
              context,
              ListOption(
                id: widget.initial?.id ?? '',
                label: _label.text.trim(),
                urgent: _urgent,
              ),
            );
          },
          child: const Text('Done'),
        ),
      ],
    );
  }
}

class _ItemDialog extends StatefulWidget {
  const _ItemDialog({this.initial, required this.sections});
  final TemplateItem? initial;
  final List<String> sections;

  @override
  State<_ItemDialog> createState() => _ItemDialogState();
}

class _ItemDialogState extends State<_ItemDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title =
      TextEditingController(text: widget.initial?.title ?? '');
  late final TextEditingController _section = TextEditingController(
    text: widget.initial?.section ??
        (widget.sections.isEmpty ? '' : widget.sections.last),
  );
  late bool _critical = widget.initial?.critical ?? false;
  late ProofType _proof = widget.initial?.proof ?? ProofType.none;

  @override
  void dispose() {
    _title.dispose();
    _section.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.initial == null ? 'Add step' : 'Edit step'),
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
                minLines: 1,
                maxLines: 3,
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
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Section (group heading)',
                  border: OutlineInputBorder(),
                ),
              ),
              if (widget.sections.isNotEmpty)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Wrap(
                    spacing: 6,
                    children: [
                      for (final s in widget.sections)
                        ActionChip(
                          label: Text(s),
                          onPressed: () => setState(() => _section.text = s),
                        ),
                    ],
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
              TemplateItem(
                id: widget.initial?.id ?? '',
                section: _section.text.trim(),
                title: _title.text.trim(),
                critical: _critical,
                proof: _proof,
              ),
            );
          },
          child: const Text('Done'),
        ),
      ],
    );
  }
}

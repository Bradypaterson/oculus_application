import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import 'equipment_repository.dart';

class EquipmentEdit {
  const EquipmentEdit({
    required this.kind,
    required this.count,
    required this.placedAt,
    this.removedAt,
    this.label,
    this.room,
    this.notes,
    this.delete = false,
  });

  final String kind;
  final int count;
  final DateTime placedAt;
  final DateTime? removedAt;
  final String? label;
  final String? room;
  final String? notes;
  final bool delete;
}

/// Adds equipment, or edits one unit when [existing] is given.
Future<EquipmentEdit?> showEquipmentDialog(
  BuildContext context, {
  EquipmentLog? existing,
  required List<String> rooms,
  bool canDelete = false,
}) =>
    showDialog<EquipmentEdit>(
      context: context,
      builder: (_) => _EquipmentDialog(
        existing: existing,
        rooms: rooms,
        canDelete: canDelete,
      ),
    );

class _EquipmentDialog extends StatefulWidget {
  const _EquipmentDialog({
    required this.existing,
    required this.rooms,
    required this.canDelete,
  });

  final EquipmentLog? existing;
  final List<String> rooms;
  final bool canDelete;

  @override
  State<_EquipmentDialog> createState() => _EquipmentDialogState();
}

class _EquipmentDialogState extends State<_EquipmentDialog> {
  late String _kind = widget.existing?.kind ?? 'air_mover';
  int _count = 1;
  late DateTime _placed = widget.existing?.placedAt.toLocal() ?? DateTime.now();
  late DateTime? _removed = widget.existing?.removedAt?.toLocal();
  late final _label = TextEditingController(text: widget.existing?.label ?? '');
  late final _notes = TextEditingController(text: widget.existing?.notes ?? '');
  late String _room = widget.existing?.roomName ?? '';
  String? _error;

  @override
  void dispose() {
    _label.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<DateTime?> _pick(DateTime from) async {
    final day = await showDatePicker(
      context: context,
      initialDate: from,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (day == null || !mounted) return null;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(from),
    );
    if (time == null) return null;
    return DateTime(day.year, day.month, day.day, time.hour, time.minute);
  }

  void _save({bool delete = false}) {
    final now = DateTime.now();
    final removed = _removed;
    if (!delete) {
      if (_placed.isAfter(now) || (removed != null && removed.isAfter(now))) {
        setState(() => _error = "That time hasn't happened yet.");
        return;
      }
      if (removed != null && removed.isBefore(_placed)) {
        setState(() => _error = 'It must be picked up after it was placed.');
        return;
      }
    }
    String? opt(String s) => s.trim().isEmpty ? null : s.trim();
    Navigator.pop(
      context,
      EquipmentEdit(
        kind: _kind,
        count: _count,
        placedAt: _placed,
        removedAt: removed,
        // A serial number belongs to one unit.
        label: _count == 1 ? opt(_label.text) : null,
        room: opt(_room),
        notes: opt(_notes.text),
        delete: delete,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final adding = widget.existing == null;
    final format = DateFormat('MMM d, h:mm a');

    return AlertDialog(
      title: Text(adding ? 'Add equipment' : 'Edit equipment'),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _kind,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Type',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final k in {...equipmentKinds.keys, _kind})
                    DropdownMenuItem(value: k, child: Text(equipmentLabel(k))),
                ],
                onChanged: (v) => setState(() => _kind = v ?? _kind),
              ),
              if (adding)
                Row(
                  children: [
                    const Expanded(child: Text('How many')),
                    IconButton(
                      tooltip: 'Fewer',
                      onPressed:
                          _count > 1 ? () => setState(() => _count--) : null,
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text('$_count', style: theme.textTheme.titleMedium),
                    IconButton(
                      tooltip: 'More',
                      onPressed:
                          _count < 50 ? () => setState(() => _count++) : null,
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                )
              else
                const SizedBox(height: 12),
              Autocomplete<String>(
                initialValue: TextEditingValue(text: _room),
                optionsBuilder: (value) {
                  final q = value.text.trim().toLowerCase();
                  return widget.rooms
                      .where((r) => q.isEmpty || r.toLowerCase().contains(q));
                },
                onSelected: (v) => _room = v,
                fieldViewBuilder: (_, controller, focus, _) => TextField(
                  controller: controller,
                  focusNode: focus,
                  textCapitalization: TextCapitalization.words,
                  onChanged: (v) => _room = v,
                  decoration: const InputDecoration(
                    labelText: 'Room (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              if (_count == 1) ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _label,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    labelText: 'Serial or unit number (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              TextField(
                controller: _notes,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Placed'),
                trailing: Text(format.format(_placed)),
                onTap: () async {
                  final t = await _pick(_placed);
                  if (t != null) setState(() => _placed = t);
                },
              ),
              if (!adding)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Picked up'),
                  subtitle: _removed == null
                      ? null
                      : const Text('Press and hold to put back on site'),
                  trailing: Text(_removed == null
                      ? 'Still on site'
                      : format.format(_removed!)),
                  onTap: () async {
                    final t = await _pick(_removed ?? DateTime.now());
                    if (t != null) setState(() => _removed = t);
                  },
                  onLongPress: _removed == null
                      ? null
                      : () => setState(() => _removed = null),
                ),
              if (_error != null)
                Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
            ],
          ),
        ),
      ),
      actions: [
        if (widget.canDelete && !adding)
          TextButton(
            onPressed: () => _save(delete: true),
            child: const Text('Delete'),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: const Text('Save')),
      ],
    );
  }
}

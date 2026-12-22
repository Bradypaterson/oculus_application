import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import 'room_repository.dart';
import 'voice_note_recorder.dart';

/// The room's notes, spoken or typed. Everyone in the company can read them;
/// owners and managers can tap to change them. For staff only, so they are
/// deliberately NOT in the rooms PDF.
class RoomNotesCard extends ConsumerWidget {
  const RoomNotesCard({super.key, required this.room, required this.canEdit});

  final Room room;
  final bool canEdit;

  Future<void> _edit(BuildContext context, WidgetRef ref) async {
    final repo = ref.read(roomRepositoryProvider);
    final text = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _NotesDialog(initial: room.notes ?? ''),
    );
    if (text != null) await repo.setNotes(room.id, text);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final notes = room.notes?.trim() ?? '';
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: canEdit ? () => _edit(context, ref) : null,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child:
                        Text('Room notes', style: theme.textTheme.titleMedium),
                  ),
                  if (canEdit)
                    Icon(Icons.edit_outlined,
                        size: 18, color: theme.colorScheme.onSurfaceVariant),
                ],
              ),
              const SizedBox(height: 8),
              if (notes.isEmpty)
                Text(
                  !canEdit
                      ? 'No notes yet.'
                      : VoiceNoteRecorder.isSupported
                      ? 'Hold the button below and say what matters about this '
                          'room, or tap here to type.'
                      : 'Tap to type notes about this room.',
                  style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                )
              else
                Text(notes),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotesDialog extends StatefulWidget {
  const _NotesDialog({required this.initial});
  final String initial;

  @override
  State<_NotesDialog> createState() => _NotesDialogState();
}

class _NotesDialogState extends State<_NotesDialog> {
  late final _text = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Room notes'),
      content: SizedBox(
        width: 500,
        child: TextField(
          controller: _text,
          autofocus: true,
          minLines: 5,
          maxLines: 12,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _text.text),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';

import 'photo_repository.dart';

class PhotoDetails {
  const PhotoDetails({required this.category, this.room, this.notes});
  final String category;
  final String? room;
  final String? notes;
}

/// Asks for category, room and notes. Room and notes are both optional.
Future<PhotoDetails?> showPhotoDetailsDialog(
  BuildContext context, {
  required List<String> roomSuggestions,
  PhotoDetails? initial,
  String title = 'Photo details',
}) {
  return showDialog<PhotoDetails>(
    context: context,
    builder: (_) => _PhotoDetailsDialog(
      title: title,
      suggestions: roomSuggestions,
      initial: initial,
    ),
  );
}

class _PhotoDetailsDialog extends StatefulWidget {
  const _PhotoDetailsDialog({
    required this.title,
    required this.suggestions,
    this.initial,
  });

  final String title;
  final List<String> suggestions;
  final PhotoDetails? initial;

  @override
  State<_PhotoDetailsDialog> createState() => _PhotoDetailsDialogState();
}

class _PhotoDetailsDialogState extends State<_PhotoDetailsDialog> {
  late String _category = widget.initial?.category ?? 'during';
  late final TextEditingController _notes =
      TextEditingController(text: widget.initial?.notes ?? '');
  TextEditingController? _room;

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Autocomplete<String>(
              initialValue:
                  TextEditingValue(text: widget.initial?.room ?? ''),
              optionsBuilder: (value) {
                final q = value.text.trim().toLowerCase();
                return widget.suggestions
                    .where((s) => q.isEmpty || s.toLowerCase().contains(q));
              },
              fieldViewBuilder: (context, controller, focus, onSubmit) {
                _room = controller;
                return TextField(
                  controller: controller,
                  focusNode: focus,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Room (optional)',
                    hintText: 'Kitchen, Bedroom...',
                    border: OutlineInputBorder(),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notes,
              minLines: 2,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Notes (optional)',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final e in photoCategories.entries)
                  DropdownMenuItem(value: e.key, child: Text(e.value)),
              ],
              onChanged: (v) => setState(() => _category = v ?? _category),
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
            PhotoDetails(
              category: _category,
              room: cleanRoom(_room?.text),
              notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
            ),
          ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

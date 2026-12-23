import 'package:material_ui/material_ui.dart';

import '../items/affected_item_repository.dart';
import 'photo_repository.dart';

class PhotoDetails {
  const PhotoDetails({
    required this.category,
    this.room,
    this.notes,
    this.itemCondition,
    this.itemName,
    this.itemCategory,
    this.draw = false,
  });
  final String category;
  final String? room;
  final String? notes;

  /// 'damaged' or 'non_salvageable' when the photo shows an affected item,
  /// otherwise null. The two fields below only matter when this is set.
  final String? itemCondition;
  final String? itemName;
  final String? itemCategory;

  /// They want to draw on the photo next.
  final bool draw;
}

/// Asks for category, room and notes. Room and notes are both optional.
/// With [offerAffectedItem] the photo can also be marked as an affected item,
/// and with [offerDrawing] they can ask to draw on it next.
Future<PhotoDetails?> showPhotoDetailsDialog(
  BuildContext context, {
  required List<String> roomSuggestions,
  PhotoDetails? initial,
  String title = 'Photo details',
  bool offerAffectedItem = false,
  bool showCategory = true,
  bool offerDrawing = false,
}) {
  return showDialog<PhotoDetails>(
    context: context,
    builder: (_) => _PhotoDetailsDialog(
      title: title,
      suggestions: roomSuggestions,
      initial: initial,
      offerAffectedItem: offerAffectedItem,
      showCategory: showCategory,
      offerDrawing: offerDrawing,
    ),
  );
}

class _PhotoDetailsDialog extends StatefulWidget {
  const _PhotoDetailsDialog({
    required this.title,
    required this.suggestions,
    this.initial,
    required this.offerAffectedItem,
    required this.showCategory,
    required this.offerDrawing,
  });

  final String title;
  final List<String> suggestions;
  final PhotoDetails? initial;
  final bool offerAffectedItem;
  final bool showCategory;
  final bool offerDrawing;

  @override
  State<_PhotoDetailsDialog> createState() => _PhotoDetailsDialogState();
}

class _PhotoDetailsDialogState extends State<_PhotoDetailsDialog> {
  late String _category = widget.initial?.category ?? 'during';
  late final TextEditingController _notes =
      TextEditingController(text: widget.initial?.notes ?? '');
  TextEditingController? _room;

  /// Null means this is an ordinary photo.
  String? _condition;
  final _itemName = TextEditingController();
  String _itemCategory = 'other';
  bool _draw = false;

  @override
  void dispose() {
    _notes.dispose();
    _itemName.dispose();
    super.dispose();
  }

  List<Widget> _affectedItemSection(BuildContext context) => [
        Text('Affected item', style: Theme.of(context).textTheme.titleSmall),
        for (final e in itemConditions.entries)
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            controlAffinity: ListTileControlAffinity.leading,
            title: Text(e.value),
            value: _condition == e.key,
            // An item is one or the other: ticking one clears the other, and
            // unticking makes this an ordinary photo again.
            onChanged: (on) =>
                setState(() => _condition = on == true ? e.key : null),
          ),
        if (_condition != null) ...[
          const SizedBox(height: 8),
          TextField(
            controller: _itemName,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Item name (optional)',
              hintText: 'Leather sofa, 55 inch TV...',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            key: const ValueKey('item-category'),
            initialValue: _itemCategory,
            decoration: const InputDecoration(
              labelText: 'Item category',
              border: OutlineInputBorder(),
            ),
            items: [
              for (final e in itemCategories.entries)
                DropdownMenuItem(value: e.key, child: Text(e.value)),
            ],
            onChanged: (v) =>
                setState(() => _itemCategory = v ?? _itemCategory),
          ),
        ],
        const SizedBox(height: 12),
      ];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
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
            if (widget.offerAffectedItem) ..._affectedItemSection(context),
            // An affected item has its own category, so only one is shown.
            if (_condition == null && widget.showCategory)
              DropdownButtonFormField<String>(
                key: const ValueKey('photo-category'),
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
            if (widget.offerDrawing)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                controlAffinity: ListTileControlAffinity.leading,
                title: const Text('Draw on it next'),
                value: _draw,
                onChanged: (on) => setState(() => _draw = on ?? false),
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
              category: _condition == null ? _category : 'damage',
              itemCondition: _condition,
              itemName: _itemName.text.trim(),
              itemCategory: _itemCategory,
              room: cleanRoom(_room?.text),
              notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
              draw: _draw,
            ),
          ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

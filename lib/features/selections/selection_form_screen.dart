import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../photos/photo_repository.dart';
import '../photos/room_field.dart';
import 'selection_repository.dart';

/// Add a customer selection (selection == null) or edit one.
class SelectionFormScreen extends ConsumerStatefulWidget {
  const SelectionFormScreen({super.key, required this.jobId, this.selection});

  final String jobId;
  final CustomerSelection? selection;

  @override
  ConsumerState<SelectionFormScreen> createState() =>
      _SelectionFormScreenState();
}

class _SelectionFormScreenState extends ConsumerState<SelectionFormScreen> {
  late String _kind = widget.selection?.kind ?? 'flooring';
  late final _product =
      TextEditingController(text: widget.selection?.product ?? '');
  late final _brand =
      TextEditingController(text: widget.selection?.brand ?? '');
  late final _colorName =
      TextEditingController(text: widget.selection?.colorName ?? '');
  late final _colorCode =
      TextEditingController(text: widget.selection?.colorCode ?? '');
  late final _finish =
      TextEditingController(text: widget.selection?.finish ?? '');
  late final _quantity =
      TextEditingController(text: widget.selection?.quantity ?? '');
  late final _notes =
      TextEditingController(text: widget.selection?.notes ?? '');
  TextEditingController? _room;
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    for (final c in [
      _product,
      _brand,
      _colorName,
      _colorCode,
      _finish,
      _quantity,
      _notes,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _text(TextEditingController c) =>
      c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save() async {
    if (_text(_product) == null &&
        _text(_colorName) == null &&
        _text(_colorCode) == null) {
      setState(() => _error = 'Enter a product or a color.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref.read(selectionRepositoryProvider).save(
            id: widget.selection?.id,
            jobId: widget.jobId,
            kind: _kind,
            roomName: cleanRoom(_room?.text),
            product: _text(_product),
            brand: _text(_brand),
            colorName: _text(_colorName),
            colorCode: _text(_colorCode),
            finish: _text(_finish),
            quantity: _text(_quantity),
            notes: _text(_notes),
            recordedBy: ref.read(authControllerProvider).user?.displayName,
          );
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = 'Could not save: $e';
      });
    }
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete selection?'),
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
    if (ok != true || !mounted) return;
    await ref
        .read(selectionRepositoryProvider)
        .softDelete(widget.selection!.id);
    if (mounted) Navigator.of(context).pop();
  }

  Widget _field(
    TextEditingController c,
    String label, {
    String? hint,
    int maxLines = 1,
    TextCapitalization caps = TextCapitalization.words,
  }) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: TextField(
          controller: c,
          maxLines: maxLines,
          textCapitalization: caps,
          decoration: InputDecoration(
            labelText: label,
            hintText: hint,
            border: const OutlineInputBorder(),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final paint = _kind == 'paint';
    return Scaffold(
      appBar: AppBar(
        title: Text(
            widget.selection == null ? 'Add selection' : 'Edit selection'),
        actions: [
          if (widget.selection != null)
            IconButton(
              tooltip: 'Delete selection',
              icon: const Icon(Icons.delete_outline),
              onPressed: _saving ? null : _delete,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _kind,
              decoration: const InputDecoration(
                labelText: 'Type',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final e in selectionKinds.entries)
                  DropdownMenuItem(value: e.key, child: Text(e.value)),
              ],
              onChanged: (v) => setState(() => _kind = v ?? _kind),
            ),
            const SizedBox(height: 16),
            RoomField(
              initial: widget.selection?.roomName,
              suggestions: ref.watch(roomSuggestionsProvider(widget.jobId)),
              onController: (c) => _room = c,
            ),
            const SizedBox(height: 16),
            _field(_brand, 'Brand (optional)',
                hint: paint ? 'Benjamin Moore, Sherwin-Williams...' : null),
            _field(_product, paint ? 'Product line (optional)' : 'Product',
                hint: paint ? null : 'Name, style or item number'),
            _field(_colorName, 'Color name'),
            _field(_colorCode, 'Color code',
                hint: paint ? 'The code on the swatch' : null,
                caps: TextCapitalization.characters),
            _field(_finish, 'Finish (optional)',
                hint: paint ? 'Eggshell, satin, semi-gloss...' : null),
            _field(_quantity, 'Quantity (optional)',
                hint: paint ? '2 gallons' : '250 sq ft'),
            _field(_notes, 'Notes (optional)',
                maxLines: 3, caps: TextCapitalization.sentences),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Text(_saving ? 'Saving...' : 'Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

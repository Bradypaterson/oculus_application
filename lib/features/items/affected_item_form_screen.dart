import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../photos/photo_capture.dart';
import '../photos/photo_image.dart';
import '../photos/photo_repository.dart';
import '../photos/photo_viewer_screen.dart';
import '../photos/room_field.dart';
import 'affected_item_repository.dart';

/// Add an affected item (item == null) or edit one. Everyone on the job can add
/// and edit; only owners and managers can delete.
class AffectedItemFormScreen extends ConsumerStatefulWidget {
  const AffectedItemFormScreen({super.key, required this.jobId, this.item});

  final String jobId;
  final AffectedItem? item;

  @override
  ConsumerState<AffectedItemFormScreen> createState() =>
      _AffectedItemFormScreenState();
}

class _AffectedItemFormScreenState
    extends ConsumerState<AffectedItemFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.item?.name ?? '');
  late final _qty =
      TextEditingController(text: '${widget.item?.quantity ?? 1}');
  late final _notes = TextEditingController(text: widget.item?.notes ?? '');
  TextEditingController? _room;
  late String _category = widget.item?.category ?? 'furniture';
  late String _condition = widget.item?.condition ?? 'damaged';

  /// Pictures taken on this screen; they are stored when the item is saved.
  final _newPhotos = <String>[];

  /// Set after the first save, so a retry never adds the item twice.
  late String? _savedId = widget.item?.id;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _qty.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _addPhoto() async {
    final path = await pickPhotoPath(context);
    if (path != null && mounted) setState(() => _newPhotos.add(path));
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final user = ref.read(authControllerProvider).user;
    final photos = ref.read(photoRepositoryProvider);
    final room = cleanRoom(_room?.text);
    final name = _name.text.trim();
    try {
      final id = await ref.read(affectedItemRepositoryProvider).save(
            id: _savedId,
            jobId: widget.jobId,
            name: name,
            category: _category,
            condition: _condition,
            quantity: int.parse(_qty.text.trim()),
            roomName: room,
            notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
            recordedBy: user?.displayName,
          );
      _savedId = id;
      while (_newPhotos.isNotEmpty) {
        await photos.addFromFile(
          widget.jobId,
          _newPhotos.first,
          category: 'damage',
          caption: name,
          roomName: room,
          takenBy: user?.displayName,
          itemId: id,
        );
        _newPhotos.removeAt(0);
      }
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not save: $e')));
    }
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete item?'),
        content: const Text('This also removes its photos.'),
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
        .read(affectedItemRepositoryProvider)
        .softDelete(widget.item!.id);
    if (mounted) Navigator.of(context).pop();
  }

  Widget _thumb(Widget child, {VoidCallback? onTap}) => GestureDetector(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(width: 96, height: 96, child: child),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final canDelete =
        ref.watch(authControllerProvider).user?.role.canManageJobs ?? false;
    final saved = widget.item == null
        ? const <Photo>[]
        : ref.watch(itemPhotosProvider(widget.jobId)).value?[widget.item!.id] ??
            const <Photo>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.item == null ? 'Add affected item' : 'Affected item'),
        actions: [
          if (widget.item != null && canDelete)
            IconButton(
              tooltip: 'Delete item',
              icon: const Icon(Icons.delete_outline),
              onPressed: _saving ? null : _delete,
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SegmentedButton<String>(
                segments: [
                  for (final e in itemConditions.entries)
                    ButtonSegment(value: e.key, label: Text(e.value)),
                ],
                selected: {_condition},
                onSelectionChanged: (s) => setState(() => _condition = s.first),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _name,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Item',
                  hintText: 'Leather sofa, 55 inch TV...',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Enter what the item is'
                    : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _category,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final e in itemCategories.entries)
                    DropdownMenuItem(value: e.key, child: Text(e.value)),
                ],
                onChanged: (v) => setState(() => _category = v ?? _category),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _qty,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Quantity',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (int.tryParse(v?.trim() ?? '') ?? 0) < 1
                    ? 'Enter a number, 1 or more'
                    : null,
              ),
              const SizedBox(height: 16),
              RoomField(
                initial: widget.item?.roomName,
                suggestions: ref.watch(roomSuggestionsProvider(widget.jobId)),
                onController: (c) => _room = c,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _notes,
                minLines: 2,
                maxLines: 5,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  hintText: 'Brand, age, serial number, damage',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (var n = 0; n < saved.length; n++)
                    _thumb(
                      PhotoImage(
                        key: ValueKey(saved[n].id),
                        photo: saved[n],
                        cacheWidth: 300,
                      ),
                      onTap: () => Navigator.of(context, rootNavigator: true).push(
                        MaterialPageRoute(
                          builder: (_) => PhotoViewerScreen(
                            photos: saved,
                            initialIndex: n,
                          ),
                        ),
                      ),
                    ),
                  for (final path in _newPhotos)
                    _thumb(Image.file(
                      File(path),
                      fit: BoxFit.cover,
                      cacheWidth: 300,
                    )),
                  OutlinedButton.icon(
                    onPressed: _saving ? null : _addPhoto,
                    icon: const Icon(Icons.add_a_photo_outlined),
                    label: const Text('Add photo'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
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
      ),
    );
  }
}

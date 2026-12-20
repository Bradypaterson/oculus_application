import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import 'photo_details_dialog.dart';
import 'photo_image.dart';
import 'photo_repository.dart';

/// Full-screen photo viewer: swipe between photos, pinch to zoom.
/// Only owners and managers can delete.
class PhotoViewerScreen extends ConsumerStatefulWidget {
  const PhotoViewerScreen({
    super.key,
    required this.photos,
    required this.initialIndex,
  });

  final List<Photo> photos;
  final int initialIndex;

  @override
  ConsumerState<PhotoViewerScreen> createState() => _PhotoViewerScreenState();
}

class _PhotoViewerScreenState extends ConsumerState<PhotoViewerScreen> {
  late final PageController _controller =
      PageController(initialPage: widget.initialIndex);
  late int _index = widget.initialIndex;
  late final List<Photo> _photos = [...widget.photos];

  Future<void> _edit(Photo photo) async {
    final result = await showPhotoDetailsDialog(
      context,
      title: 'Edit photo',
      roomSuggestions: ref.read(roomSuggestionsProvider(photo.jobId)),
      initial: PhotoDetails(
        category: photo.category,
        room: photo.roomName,
        notes: photo.caption,
      ),
    );
    if (result == null) return;
    final repo = ref.read(photoRepositoryProvider);
    await repo.updateDetails(
      photo.id,
      category: result.category,
      roomName: result.room,
      caption: result.notes,
    );
    final fresh = await repo.getById(photo.id);
    if (fresh != null && mounted) {
      setState(() => _photos[_photos.indexWhere((p) => p.id == photo.id)] = fresh);
    }
  }

  Future<void> _delete(Photo photo) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete photo?'),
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
    await ref.read(photoRepositoryProvider).softDelete(photo.id);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canManage =
        ref.watch(authControllerProvider).user?.role.canManageJobs ?? false;
    final photo = _photos[_index];
    final info = [
      photoCategoryLabel(photo.category),
      DateFormat('MMM d, h:mm a').format(photo.takenAt),
      if (photo.takenBy != null && photo.takenBy!.isNotEmpty) photo.takenBy!,
    ].join(' • ');
    final room = cleanRoom(photo.roomName);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text('${_index + 1} of ${_photos.length}'),
        actions: [
          IconButton(
            tooltip: 'Edit room and notes',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => _edit(photo),
          ),
          if (canManage)
            IconButton(
              tooltip: 'Delete photo',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _delete(photo),
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: _photos.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (_, i) => InteractiveViewer(
                child: Center(
                  child: PhotoImage(
                    key: ValueKey(_photos[i].id),
                    photo: _photos[i],
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            color: Colors.black,
            padding: const EdgeInsets.all(16),
            child: SafeArea(
              top: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    room ?? 'No room',
                    style: TextStyle(
                      color: room == null ? Colors.white54 : Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                  if (photo.caption != null && photo.caption!.isNotEmpty)
                    Text(
                      photo.caption!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  Text(info, style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

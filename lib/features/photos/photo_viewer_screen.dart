import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import '../items/affected_item_repository.dart';
import '../jobs/job_repository.dart';
import 'photo_details_dialog.dart';
import 'photo_download.dart';
import 'photo_image.dart';
import 'photo_markup_screen.dart';
import 'photo_repository.dart';

/// Full-screen photo viewer: swipe between photos, pinch to zoom.
/// Only owners and managers can download or delete.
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
      // A photo that already belongs to an item is changed on that item.
      offerAffectedItem: !isAffectedPhoto(photo),
      showCategory: !isAffectedPhoto(photo),
      roomSuggestions: ref.read(roomSuggestionsProvider(photo.jobId)),
      initial: PhotoDetails(
        category: photo.category,
        room: photo.roomName,
        notes: photo.caption,
      ),
    );
    if (result == null || !mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final repo = ref.read(photoRepositoryProvider);
    final condition = result.itemCondition;
    if (condition != null) {
      final typed = result.itemName ?? '';
      await ref.read(affectedItemRepositoryProvider).createFromPhoto(
            photo,
            name: typed.isEmpty ? 'Unnamed item' : typed,
            category: result.itemCategory ?? 'other',
            condition: condition,
            roomName: result.room,
            notes: result.notes,
            recordedBy: ref.read(authControllerProvider).user?.displayName,
          );
      messenger.showSnackBar(
        const SnackBar(content: Text('Added to Affected items')),
      );
    } else {
      await repo.updateDetails(
        photo.id,
        category: result.category,
        roomName: result.room,
        caption: result.notes,
      );
    }
    final fresh = await repo.getById(photo.id);
    if (fresh != null && mounted) {
      setState(() => _photos[_photos.indexWhere((p) => p.id == photo.id)] = fresh);
    }
  }

  /// The drawn-on copy takes this photo's place on screen; the original is the
  /// next one along.
  Future<void> _draw(Photo photo) async {
    final copy = await drawOnPhoto(
      context,
      ref.read(photoRepositoryProvider),
      photo,
    );
    if (copy == null || !mounted) return;
    setState(() =>
        _photos.insert(_photos.indexWhere((p) => p.id == photo.id), copy));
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
    final jobName = ref.watch(jobProvider(photo.jobId)).value?.clientName;
    final info = [
      photoLabel(photo),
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
            tooltip: 'Draw on photo',
            icon: const Icon(Icons.draw_outlined),
            onPressed: () => _draw(photo),
          ),
          if (canManage)
            IconButton(
              tooltip: 'Download',
              icon: const Icon(Icons.download_outlined),
              onPressed: () => downloadPhotos(
                context,
                ref.read(photoRepositoryProvider),
                [photo],
                jobName: jobName ?? '',
              ),
            ),
          IconButton(
            tooltip: 'Edit photo',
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

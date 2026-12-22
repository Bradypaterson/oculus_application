import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import 'photo_repository.dart';

/// Shows a job photo. If the picture was taken on another phone it is
/// downloaded first.
class PhotoImage extends ConsumerStatefulWidget {
  const PhotoImage({
    super.key,
    required this.photo,
    this.fit = BoxFit.cover,
    this.cacheWidth,
  });

  final Photo photo;
  final BoxFit fit;
  final int? cacheWidth;

  @override
  ConsumerState<PhotoImage> createState() => _PhotoImageState();
}

class _PhotoImageState extends ConsumerState<PhotoImage> {
  late Future<String?> _path =
      ref.read(photoRepositoryProvider).localFileFor(widget.photo);

  @override
  void didUpdateWidget(PhotoImage old) {
    super.didUpdateWidget(old);
    if (old.photo.id != widget.photo.id) {
      _path = ref.read(photoRepositoryProvider).localFileFor(widget.photo);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).colorScheme.surfaceContainerHighest;
    return FutureBuilder<String?>(
      future: _path,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return Container(
            color: bg,
            child: const Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        }
        final path = snap.data;
        if (path == null) {
          return Container(
            color: bg,
            child: const Icon(Icons.cloud_download_outlined),
          );
        }
        return Image.file(
          File(path),
          fit: widget.fit,
          cacheWidth: widget.cacheWidth,
          errorBuilder: (_, __, ___) => Container(
            color: bg,
            child: const Icon(Icons.broken_image_outlined),
          ),
        );
      },
    );
  }
}

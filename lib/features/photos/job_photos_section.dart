import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import 'add_photo_flow.dart';
import 'job_photos_screen.dart';
import 'photo_image.dart';
import 'photo_repository.dart';
import 'photo_viewer_screen.dart';

/// Photo preview on the job details screen. Everyone can add photos.
class JobPhotosSection extends ConsumerWidget {
  const JobPhotosSection({super.key, required this.jobId});

  final String jobId;

  static const _previewCount = 8;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photos = ref.watch(jobPhotosProvider(jobId)).value ?? const <Photo>[];
    final theme = Theme.of(context);
    final preview = photos.take(_previewCount).toList();
    final unlabeled = photos
        .where((p) => !isAffectedPhoto(p) && cleanRoom(p.roomName) == null)
        .length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.photo_library_outlined),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    photos.isEmpty ? 'Photos' : 'Photos (${photos.length})',
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                FilledButton.tonalIcon(
                  onPressed: () => addPhotoToJob(context, ref, jobId),
                  icon: const Icon(Icons.add_a_photo_outlined),
                  label: const Text('Add photo'),
                ),
              ],
            ),
            if (photos.isNotEmpty && unlabeled > 0)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text('$unlabeled without a room',
                    style: theme.textTheme.bodySmall),
              ),
            const SizedBox(height: 12),
            if (photos.isEmpty)
              Text('No photos yet.', style: theme.textTheme.bodyMedium)
            else ...[
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: preview.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 110,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                ),
                itemBuilder: (_, i) => GestureDetector(
                  onTap: () => Navigator.of(context, rootNavigator: true).push(
                    MaterialPageRoute(
                      builder: (_) => PhotoViewerScreen(
                        photos: preview,
                        initialIndex: i,
                      ),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: PhotoImage(
                      key: ValueKey(preview[i].id),
                      photo: preview[i],
                      cacheWidth: 300,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => JobPhotosScreen(jobId: jobId),
                    ),
                  ),
                  icon: const Icon(Icons.grid_view),
                  label: Text('See all ${photos.length}'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

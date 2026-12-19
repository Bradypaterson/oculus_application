import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../auth/auth_controller.dart';
import 'photo_capture.dart';
import 'photo_repository.dart';
import 'photo_viewer_screen.dart';

/// Photo grid for one job. Everyone can add photos.
class JobPhotosSection extends ConsumerWidget {
  const JobPhotosSection({super.key, required this.jobId});

  final String jobId;

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final path = await pickPhotoPath(context);
    if (path == null || !context.mounted) return;

    final details = await showDialog<_PhotoDetails>(
      context: context,
      builder: (_) => const _PhotoDetailsDialog(),
    );
    if (details == null) return;

    final user = ref.read(authControllerProvider).user;
    await ref.read(photoRepositoryProvider).addFromFile(
          jobId,
          path,
          category: details.category,
          caption: details.caption.isEmpty ? null : details.caption,
          takenBy: user?.displayName,
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photos = ref.watch(jobPhotosProvider(jobId)).value ?? const <Photo>[];
    final theme = Theme.of(context);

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
                  onPressed: () => _add(context, ref),
                  icon: const Icon(Icons.add_a_photo_outlined),
                  label: const Text('Add photo'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (photos.isEmpty)
              Text('No photos yet.', style: theme.textTheme.bodyMedium)
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: photos.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 110,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                ),
                itemBuilder: (_, i) => GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => PhotoViewerScreen(
                        photos: photos,
                        initialIndex: i,
                      ),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.file(
                      File(photos[i].localPath),
                      fit: BoxFit.cover,
                      cacheWidth: 300,
                      errorBuilder: (_, __, ___) => Container(
                        color: theme.colorScheme.surfaceContainerHighest,
                        child: const Icon(Icons.broken_image_outlined),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PhotoDetails {
  const _PhotoDetails(this.category, this.caption);
  final String category;
  final String caption;
}

class _PhotoDetailsDialog extends StatefulWidget {
  const _PhotoDetailsDialog();

  @override
  State<_PhotoDetailsDialog> createState() => _PhotoDetailsDialogState();
}

class _PhotoDetailsDialogState extends State<_PhotoDetailsDialog> {
  String _category = 'during';
  final _caption = TextEditingController();

  @override
  void dispose() {
    _caption.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Photo details'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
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
          const SizedBox(height: 12),
          TextField(
            controller: _caption,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Caption (optional)',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () =>
              Navigator.pop(context, _PhotoDetails(_category, _caption.text.trim())),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

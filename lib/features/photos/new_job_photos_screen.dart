import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/auth_controller.dart';
import '../jobs/job_detail_screen.dart';
import '../jobs/job_form_screen.dart';
import 'photo_repository.dart';

/// The yellow "New job" button on Home: take photos first, then fill in the job. The
/// photos are saved to the job once it exists.
class NewJobPhotosScreen extends ConsumerStatefulWidget {
  const NewJobPhotosScreen({super.key});

  @override
  ConsumerState<NewJobPhotosScreen> createState() => _NewJobPhotosScreenState();
}

class _NewJobPhotosScreenState extends ConsumerState<NewJobPhotosScreen> {
  final List<String> _paths = [];

  /// Set once the job is saved. If a photo then fails to save, trying again
  /// must use this job, not make a second one.
  String? _jobId;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    // Straight to the camera, that's what they came for.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _camera();
    });
  }

  void _snack(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _add(Future<List<XFile>> Function(ImagePicker) pick) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final files = await pick(ImagePicker());
      if (mounted) setState(() => _paths.addAll(files.map((f) => f.path)));
    } catch (e) {
      _snack('Could not open photos: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _camera() => _add((picker) async {
        final file = await picker.pickImage(
          source: ImageSource.camera,
          imageQuality: 80,
          maxWidth: 2400,
        );
        return [if (file != null) file];
      });

  Future<void> _gallery() => _add(
        (picker) => picker.pickMultiImage(imageQuality: 80, maxWidth: 2400),
      );

  Future<void> _next() async {
    if (_busy || _paths.isEmpty) return;
    if (_jobId == null) {
      final id = await Navigator.of(context).push<String>(
        MaterialPageRoute<String>(builder: (_) => const JobFormScreen()),
      );
      // Backed out of the form: the photos are still here.
      if (id == null || !mounted) return;
      _jobId = id;
    }

    setState(() => _busy = true);
    final jobId = _jobId!;
    final photos = ref.read(photoRepositoryProvider);
    final takenBy = ref.read(authControllerProvider).user?.displayName;
    final total = _paths.length;
    try {
      while (_paths.isNotEmpty) {
        await photos.addFromFile(
          jobId,
          _paths.first,
          category: 'before',
          takenBy: takenBy,
        );
        _paths.removeAt(0); // Saved, so a retry won't save it twice.
      }
    } catch (e) {
      if (mounted) setState(() => _busy = false);
      _snack('The job is saved, but ${_paths.length} of its photos '
          'could not be: $e');
      return;
    }
    if (!mounted) return;
    _snack('Job created with $total photo${total == 1 ? '' : 's'}');
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => JobDetailScreen(jobId: jobId)),
    );
  }

  Future<void> _confirmLeave() async {
    if (_busy) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Discard photos?'),
        content: Text(_jobId == null
            ? 'No job has been created yet, so these photos will be lost.'
            : 'The job is saved, but these photos are not.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Keep'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Discard'),
          ),
        ],
      ),
    );
    if (ok == true && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PopScope(
      canPop: _paths.isEmpty && !_busy,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmLeave();
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('New job photos')),
        body: _paths.isEmpty
            ? Center(
                child: Text(
                  'Take or choose at least one photo.',
                  style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                ),
              )
            : GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 160,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: _paths.length,
                itemBuilder: (_, i) => Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        File(_paths[i]),
                        fit: BoxFit.cover,
                        cacheWidth: 480,
                      ),
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: IconButton.filledTonal(
                        tooltip: 'Remove photo',
                        icon: const Icon(Icons.close, size: 18),
                        onPressed: _busy
                            ? null
                            : () => setState(() => _paths.removeAt(i)),
                      ),
                    ),
                  ],
                ),
              ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _busy ? null : _camera,
                        icon: const Icon(Icons.photo_camera),
                        label: const Text('Take photo'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _busy ? null : _gallery,
                        icon: const Icon(Icons.photo_library),
                        label: const Text('Gallery'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: _busy || _paths.isEmpty ? null : _next,
                  child: Text(
                      _jobId == null ? 'Next: job details' : 'Save photos'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

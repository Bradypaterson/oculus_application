import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../jobs/job_picker.dart';
import 'add_photo_flow.dart';

/// The yellow "Quick Capture" button on Home: pick a job, then take or choose a
/// photo for it.
Future<void> quickCapture(BuildContext context, WidgetRef ref) async {
  final choice =
      await showJobPicker(context, title: 'Add a photo to which job?');
  final job = choice?.job;
  if (job == null || !context.mounted) return;
  await addPhotoToJob(
    context,
    ref,
    job.id,
    savedMessage: 'Photo saved to ${job.clientName}',
  );
}

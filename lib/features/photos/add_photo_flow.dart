import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/auth_controller.dart';
import 'photo_capture.dart';
import 'photo_details_dialog.dart';
import 'photo_repository.dart';

/// Take or choose a photo, ask for room and notes (both optional), save it.
Future<void> addPhotoToJob(
  BuildContext context,
  WidgetRef ref,
  String jobId,
) async {
  final path = await pickPhotoPath(context);
  if (path == null || !context.mounted) return;

  final details = await showPhotoDetailsDialog(
    context,
    roomSuggestions: ref.read(roomSuggestionsProvider(jobId)),
  );
  if (details == null) return;

  final user = ref.read(authControllerProvider).user;
  await ref.read(photoRepositoryProvider).addFromFile(
        jobId,
        path,
        category: details.category,
        caption: details.notes,
        roomName: details.room,
        takenBy: user?.displayName,
      );
}

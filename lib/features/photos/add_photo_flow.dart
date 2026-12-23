import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/auth_controller.dart';
import '../items/affected_item_repository.dart';
import 'photo_capture.dart';
import 'photo_details_dialog.dart';
import 'photo_markup_screen.dart';
import 'photo_repository.dart';

/// Take or choose a photo, ask for room and notes (both optional), save it.
/// Marked as damaged or non-salvageable, it also becomes an affected item.
/// [savedMessage] is shown once an ordinary photo is saved.
Future<void> addPhotoToJob(
  BuildContext context,
  WidgetRef ref,
  String jobId, {
  String? savedMessage,
}) async {
  final path = await pickPhotoPath(context);
  if (path == null || !context.mounted) return;
  final messenger = ScaffoldMessenger.of(context);

  final details = await showPhotoDetailsDialog(
    context,
    roomSuggestions: ref.read(roomSuggestionsProvider(jobId)),
    offerAffectedItem: true,
    offerDrawing: true,
  );
  if (details == null) return;

  final user = ref.read(authControllerProvider).user;
  final photos = ref.read(photoRepositoryProvider);

  Future<void> drawNext(String photoId) async {
    final photo = details.draw ? await photos.getById(photoId) : null;
    if (photo != null && context.mounted) {
      await drawOnPhoto(context, photos, photo);
    }
  }

  final condition = details.itemCondition;
  if (condition != null) {
    final items = ref.read(affectedItemRepositoryProvider);
    final typed = details.itemName ?? '';
    final name = typed.isEmpty ? 'Unnamed item' : typed;
    final itemId = await items.save(
      jobId: jobId,
      name: name,
      category: details.itemCategory ?? 'other',
      condition: condition,
      quantity: 1,
      roomName: details.room,
      notes: details.notes,
      recordedBy: user?.displayName,
    );
    final String photoId;
    try {
      photoId = await photos.addFromFile(
        jobId,
        path,
        category: details.category,
        caption: name,
        roomName: details.room,
        takenBy: user?.displayName,
        itemId: itemId,
      );
    } catch (e) {
      // Don't leave an item behind without its photo.
      await items.softDelete(itemId);
      messenger.showSnackBar(
        SnackBar(content: Text('Could not save the photo: $e')),
      );
      return;
    }
    messenger.showSnackBar(
      const SnackBar(content: Text('Saved to Photos and Affected items')),
    );
    await drawNext(photoId);
    return;
  }

  final photoId = await photos.addFromFile(
        jobId,
        path,
        category: details.category,
        caption: details.notes,
        roomName: details.room,
        takenBy: user?.displayName,
      );
  if (savedMessage != null) {
    messenger.showSnackBar(SnackBar(content: Text(savedMessage)));
  }
  await drawNext(photoId);
}

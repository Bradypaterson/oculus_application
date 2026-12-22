import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

/// Asks camera or gallery and returns the picked file path, or null.
/// [selfie] opens the front camera first and keeps the picture small.
Future<String?> pickPhotoPath(
  BuildContext context, {
  bool selfie = false,
}) async {
  if (kIsWeb) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Photos are only available in the phone or tablet app.'),
      ),
    );
    return null;
  }

  final source = await showModalBottomSheet<ImageSource>(
    context: context,
    builder: (ctx) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.photo_camera),
            title: const Text('Take a photo'),
            onTap: () => Navigator.pop(ctx, ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text('Choose from gallery'),
            onTap: () => Navigator.pop(ctx, ImageSource.gallery),
          ),
        ],
      ),
    ),
  );
  if (source == null) return null;

  try {
    final file = await ImagePicker().pickImage(
      source: source,
      imageQuality: 80,
      maxWidth: selfie ? 800 : 2400,
      preferredCameraDevice: selfie ? CameraDevice.front : CameraDevice.rear,
    );
    return file?.path;
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not open photos: $e')));
    }
    return null;
  }
}

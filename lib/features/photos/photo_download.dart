import 'dart:io';

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../data/database/app_database.dart';
import 'photo_repository.dart';

/// "Smith - Kitchen - 2026-12-23 14.05", so a saved photo still says what it is.
String _fileName(Photo photo, String jobName) => [
      jobName,
      cleanRoom(photo.roomName),
      DateFormat('yyyy-MM-dd HH.mm').format(photo.takenAt),
    ]
        .whereType<String>()
        .map((s) => s.replaceAll(RegExp(r'[\\/:*?"<>|\n\r]'), ' ').trim())
        .where((s) => s.isNotEmpty)
        .join(' - ');

/// Gets [photos] ready, then opens the phone's share sheet, where they can be
/// saved to the phone or sent to someone. Returns whether it opened.
Future<bool> downloadPhotos(
  BuildContext context,
  PhotoRepository repo,
  List<Photo> photos, {
  required String jobName,
}) async {
  if (photos.isEmpty) return false;
  final messenger = ScaffoldMessenger.of(context);
  final navigator = Navigator.of(context, rootNavigator: true);
  final screen = MediaQuery.sizeOf(context);

  // Photos taken on other phones may have to be fetched first.
  final done = ValueNotifier(0);
  final showProgress = photos.length > 1;
  if (showProgress) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: AlertDialog(
          content: ValueListenableBuilder<int>(
            valueListenable: done,
            builder: (_, n, _) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Getting photo ${n + 1} of ${photos.length}'),
                const SizedBox(height: 16),
                LinearProgressIndicator(value: n / photos.length),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Directory? folder;
  final files = <XFile>[];
  var missing = 0;
  Object? problem;
  try {
    folder = await (await getTemporaryDirectory()).createTemp('photos');
    final used = <String>{};
    for (final photo in photos) {
      final path = await repo.localFileFor(photo);
      if (path == null) {
        missing++;
      } else {
        final name = _fileName(photo, jobName);
        var unique = name;
        for (var n = 2; !used.add(unique.toLowerCase()); n++) {
          unique = '$name ($n)';
        }
        final copy = p.join(folder.path, '$unique${p.extension(path)}');
        await File(path).copy(copy);
        files.add(XFile(copy));
      }
      // Stops at the last one, so it never says "13 of 12".
      if (done.value < photos.length - 1) done.value++;
    }
  } catch (e) {
    problem = e;
  }
  if (showProgress) navigator.pop();

  try {
    if (problem != null) {
      messenger.showSnackBar(
        SnackBar(content: Text('Could not get the photos ready: $problem')),
      );
      return false;
    }
    if (missing > 0) {
      messenger.showSnackBar(SnackBar(
        content: Text(
          files.isEmpty
              ? 'These need a connection to download first.'
              : '$missing photo${missing == 1 ? '' : 's'} left out. '
                  'They need a connection to download first.',
        ),
      ));
    }
    if (files.isEmpty) return false;
    await SharePlus.instance.share(
      ShareParams(
        files: files,
        // iPads need to know where to point the share sheet.
        sharePositionOrigin: Rect.fromLTWH(screen.width / 2, 80, 1, 1),
      ),
    );
    return true;
  } catch (e) {
    messenger.showSnackBar(
      SnackBar(content: Text('Could not download: $e')),
    );
    return false;
  } finally {
    // Only copies: the app's own photos are untouched.
    try {
      await folder?.delete(recursive: true);
    } catch (_) {}
  }
}

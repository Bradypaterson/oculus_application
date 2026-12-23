import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;
import 'package:uuid/uuid.dart';

import '../../core/backend_config.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';

/// Photo categories shown when adding a photo.
const Map<String, String> photoCategories = {
  'before': 'Before',
  'during': 'During',
  'after': 'After',
  'damage': 'Damage',
  'equipment': 'Equipment',
};

String photoCategoryLabel(String id) => photoCategories[id] ?? id;

/// True when the photo belongs to an affected item. These photos show in Photos
/// under their own "Affected items" category as well as with their item.
bool isAffectedPhoto(Photo photo) => photo.itemId != null;

/// The category to show for a photo.
String photoLabel(Photo photo) => isAffectedPhoto(photo)
    ? 'Affected item'
    : photoCategoryLabel(photo.category);

/// Room names offered when none have been used on a job yet.
const defaultRooms = [
  'Kitchen',
  'Living room',
  'Dining room',
  'Bedroom',
  'Bathroom',
  'Basement',
  'Hallway',
  'Laundry',
  'Garage',
  'Attic',
  'Exterior',
];

/// Trims a room name; empty becomes null (unlabeled).
String? cleanRoom(String? room) {
  final t = room?.trim() ?? '';
  return t.isEmpty ? null : t;
}

/// The photo's file on this device, or null.
/// iOS moves an app's folder when the app is updated, so the full path saved
/// earlier can go stale. The file is still there: look for it in today's folder.
Future<File?> existingPhotoFile(Photo photo) async {
  if (photo.localPath.isEmpty) return null;
  final saved = File(photo.localPath);
  if (await saved.exists()) return saved;
  final docs = await getApplicationDocumentsDirectory();
  final moved = File(
      p.join(docs.path, 'photos', photo.jobId, p.basename(photo.localPath)));
  return await moved.exists() ? moved : null;
}

/// Photo counts per job, with the newest photo for a thumbnail.
class PhotoStats {
  const PhotoStats({this.total = 0, this.unlabeled = 0, this.latest});
  final int total;
  final int unlabeled;
  final Photo? latest;
}

final photoStatsProvider = StreamProvider<Map<String, PhotoStats>>((ref) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.photos)
    ..where((ph) => ph.deletedAt.isNull())
    ..orderBy([(ph) => OrderingTerm.desc(ph.takenAt)]);
  return query.watch().map((rows) {
    final result = <String, PhotoStats>{};
    for (final r in rows) {
      final cur = result[r.jobId] ?? const PhotoStats();
      result[r.jobId] = PhotoStats(
        total: cur.total + 1,
        unlabeled: cur.unlabeled +
            (!isAffectedPhoto(r) && cleanRoom(r.roomName) == null ? 1 : 0),
        latest: cur.latest ?? r,
      );
    }
    return result;
  });
});

/// Rooms already used on this job first, then the common ones.
final roomSuggestionsProvider =
    Provider.family<List<String>, String>((ref, jobId) {
  final photos = ref.watch(jobPhotosProvider(jobId)).value ?? const <Photo>[];
  final seen = <String>{};
  final out = <String>[];
  void add(String? name) {
    final n = cleanRoom(name);
    if (n != null && seen.add(n.toLowerCase())) out.add(n);
  }

  for (final ph in photos) {
    add(ph.roomName);
  }
  defaultRooms.forEach(add);
  return out;
});

final photoRepositoryProvider = Provider<PhotoRepository>(
  (ref) => PhotoRepository(ref.watch(databaseProvider)),
);

/// Newest first, deleted photos hidden. Includes photos of affected items.
final jobPhotosProvider =
    StreamProvider.family<List<Photo>, String>((ref, jobId) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.photos)
    ..where((ph) => ph.jobId.equals(jobId) & ph.deletedAt.isNull())
    ..orderBy([(ph) => OrderingTerm.desc(ph.takenAt)]);
  return query.watch();
});

class PhotoRepository {
  PhotoRepository(this._db);
  final AppDatabase _db;

  /// Copies the picked file into the app's own storage and records it.
  /// Returns the new photo id.
  Future<String> addFromFile(
    String jobId,
    String sourcePath, {
    required String category,
    String? caption,
    String? takenBy,
    String? roomName,
    String? itemId,
  }) async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(docs.path, 'photos', jobId));
    await dir.create(recursive: true);

    final id = const Uuid().v4();
    var ext = p.extension(sourcePath);
    if (ext.isEmpty) ext = '.jpg';
    final dest = p.join(dir.path, '$id$ext');
    await File(sourcePath).copy(dest);

    await _db.into(_db.photos).insert(
          PhotosCompanion.insert(
            id: id,
            jobId: jobId,
            category: category,
            localPath: dest,
            takenAt: DateTime.now(),
            caption: Value(caption),
            takenBy: Value(takenBy),
            roomName: Value(cleanRoom(roomName)),
            itemId: Value(itemId),
          ),
        );
    return id;
  }

  /// Saves [jpg], a drawn-on copy of [original], as a photo of its own with the
  /// same details. It sorts right beside the original.
  Future<Photo?> addDrawnCopy(Photo original, List<int> jpg) async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(docs.path, 'photos', original.jobId));
    await dir.create(recursive: true);
    final id = const Uuid().v4();
    final dest = p.join(dir.path, '$id.jpg');
    await File(dest).writeAsBytes(jpg);

    // The details may have been edited since the screen opened.
    final now = await getById(original.id) ?? original;
    await _db.into(_db.photos).insert(
          PhotosCompanion.insert(
            id: id,
            jobId: now.jobId,
            category: now.category,
            localPath: dest,
            takenAt: now.takenAt.add(const Duration(seconds: 1)),
            caption: Value(now.caption),
            takenBy: Value(now.takenBy),
            roomName: Value(now.roomName),
            itemId: Value(now.itemId),
          ),
        );
    return getById(id);
  }

  Future<Photo?> getById(String id) => (_db.select(_db.photos)
        ..where((ph) => ph.id.equals(id)))
      .getSingleOrNull();

  /// Changes the category, room or notes of a photo. Room and notes are optional.
  Future<void> updateDetails(
    String photoId, {
    required String category,
    String? roomName,
    String? caption,
  }) async {
    await (_db.update(_db.photos)..where((ph) => ph.id.equals(photoId))).write(
      PhotosCompanion(
        category: Value(category),
        roomName: Value(cleanRoom(roomName)),
        caption: Value(
            (caption == null || caption.trim().isEmpty) ? null : caption.trim()),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }

  /// The file for this photo on this device. A photo taken on another phone is
  /// downloaded the first time it is needed. Returns null if it can't be had
  /// (offline, or removed).
  Future<String?> localFileFor(Photo photo) async {
    final file = await existingPhotoFile(photo);
    if (file != null) return file.path;
    final remote = photo.remotePath;
    if (remote == null || !backendConfigured) return null;

    try {
      final bytes = await sb.Supabase.instance.client.storage
          .from('job-photos')
          .download(remote);
      final docs = await getApplicationDocumentsDirectory();
      final dir = Directory(p.join(docs.path, 'photos', photo.jobId));
      await dir.create(recursive: true);
      final dest = p.join(dir.path, '${photo.id}${p.extension(remote)}');
      await File(dest).writeAsBytes(bytes);
      // Writing only localPath leaves syncStatus alone, so nothing re-uploads.
      await (_db.update(_db.photos)..where((ph) => ph.id.equals(photo.id)))
          .write(PhotosCompanion(localPath: Value(dest)));
      return dest;
    } catch (_) {
      return null;
    }
  }

  Future<void> softDelete(String photoId) async {
    await (_db.update(_db.photos)..where((ph) => ph.id.equals(photoId))).write(
      PhotosCompanion(
        deletedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }
}

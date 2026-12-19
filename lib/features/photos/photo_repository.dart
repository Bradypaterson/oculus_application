import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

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

final photoRepositoryProvider = Provider<PhotoRepository>(
  (ref) => PhotoRepository(ref.watch(databaseProvider)),
);

/// Newest first, deleted photos hidden.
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
          ),
        );
    return id;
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

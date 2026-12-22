import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';

const Map<String, String> itemCategories = {
  'furniture': 'Furniture',
  'electronics': 'Electronics',
  'appliances': 'Appliances',
  'clothing': 'Clothing & linens',
  'rugs': 'Rugs & curtains',
  'kitchen': 'Kitchenware',
  'documents': 'Books & documents',
  'decor': 'Art & decor',
  'tools': 'Tools & sports',
  'other': 'Other',
};

const Map<String, String> itemConditions = {
  'damaged': 'Damaged',
  'non_salvageable': 'Non-salvageable',
};

String itemCategoryLabel(String id) => itemCategories[id] ?? id;
String itemConditionLabel(String id) => itemConditions[id] ?? id;

final affectedItemRepositoryProvider = Provider<AffectedItemRepository>(
  (ref) => AffectedItemRepository(ref.watch(databaseProvider)),
);

/// Affected items on one job, newest first.
final jobItemsProvider =
    StreamProvider.family<List<AffectedItem>, String>((ref, jobId) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.affectedItems)
    ..where((i) => i.jobId.equals(jobId) & i.deletedAt.isNull())
    ..orderBy([(i) => OrderingTerm.desc(i.createdAt)]);
  return query.watch();
});

/// Photos of every affected item on a job, grouped by item id, oldest first.
final itemPhotosProvider =
    StreamProvider.family<Map<String, List<Photo>>, String>((ref, jobId) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.photos)
    ..where((ph) =>
        ph.jobId.equals(jobId) & ph.deletedAt.isNull() & ph.itemId.isNotNull())
    ..orderBy([(ph) => OrderingTerm.asc(ph.takenAt)]);
  return query.watch().map((rows) {
    final out = <String, List<Photo>>{};
    for (final ph in rows) {
      out.putIfAbsent(ph.itemId!, () => []).add(ph);
    }
    return out;
  });
});

class AffectedItemRepository {
  AffectedItemRepository(this._db);
  final AppDatabase _db;

  /// Creates the item when [id] is null, otherwise updates it. Returns its id.
  Future<String> save({
    String? id,
    required String jobId,
    required String name,
    required String category,
    required String condition,
    required int quantity,
    String? roomName,
    String? notes,
    String? recordedBy,
  }) async {
    if (id == null) {
      final newId = const Uuid().v4();
      await _db.into(_db.affectedItems).insert(
            AffectedItemsCompanion.insert(
              id: newId,
              jobId: jobId,
              name: name,
              category: category,
              condition: condition,
              quantity: Value(quantity),
              roomName: Value(roomName),
              notes: Value(notes),
              recordedBy: Value(recordedBy),
            ),
          );
      return newId;
    }
    await (_db.update(_db.affectedItems)..where((i) => i.id.equals(id))).write(
      AffectedItemsCompanion(
        name: Value(name),
        category: Value(category),
        condition: Value(condition),
        quantity: Value(quantity),
        roomName: Value(roomName),
        notes: Value(notes),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
    return id;
  }

  /// Turns a saved job photo into a new affected item that owns the photo.
  /// Both changes happen together or not at all.
  Future<void> createFromPhoto(
    Photo photo, {
    required String name,
    required String category,
    required String condition,
    String? roomName,
    String? notes,
    String? recordedBy,
  }) async {
    await _db.transaction(() async {
      final itemId = await save(
        jobId: photo.jobId,
        name: name,
        category: category,
        condition: condition,
        quantity: 1,
        roomName: roomName,
        notes: notes,
        recordedBy: recordedBy,
      );
      await (_db.update(_db.photos)..where((ph) => ph.id.equals(photo.id)))
          .write(
        PhotosCompanion(
          itemId: Value(itemId),
          category: const Value('damage'),
          caption: Value(name),
          roomName: Value(roomName),
          updatedAt: Value(DateTime.now()),
          syncStatus: const Value('pending'),
        ),
      );
    });
  }

  /// Removes the item and its photos. Owners and managers only.
  Future<void> softDelete(String id) async {
    final now = DateTime.now();
    await _db.transaction(() async {
      await (_db.update(_db.photos)
            ..where((ph) => ph.itemId.equals(id) & ph.deletedAt.isNull()))
          .write(
        PhotosCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
          syncStatus: const Value('pending'),
        ),
      );
      await (_db.update(_db.affectedItems)..where((i) => i.id.equals(id)))
          .write(
        AffectedItemsCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
          syncStatus: const Value('pending'),
        ),
      );
    });
  }
}

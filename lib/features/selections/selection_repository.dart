import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';

const Map<String, String> selectionKinds = {
  'flooring': 'Flooring',
  'tile': 'Tile',
  'baseboard': 'Baseboards',
  'trim': 'Trim & casing',
  'paint': 'Paint',
  'countertop': 'Countertops',
  'cabinet': 'Cabinets',
  'door': 'Doors & hardware',
  'fixture': 'Fixtures',
  'other': 'Other',
};

String selectionKindLabel(String id) => selectionKinds[id] ?? id;

final selectionRepositoryProvider = Provider<SelectionRepository>(
  (ref) => SelectionRepository(ref.watch(databaseProvider)),
);

/// What the customer picked on one job, oldest first.
final jobSelectionsProvider =
    StreamProvider.family<List<CustomerSelection>, String>((ref, jobId) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.customerSelections)
    ..where((s) => s.jobId.equals(jobId) & s.deletedAt.isNull())
    ..orderBy([(s) => OrderingTerm.asc(s.createdAt)]);
  return query.watch();
});

/// Number of selections per job.
final selectionCountsProvider = StreamProvider<Map<String, int>>((ref) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.customerSelections)
    ..where((s) => s.deletedAt.isNull());
  return query.watch().map((rows) {
    final out = <String, int>{};
    for (final r in rows) {
      out[r.jobId] = (out[r.jobId] ?? 0) + 1;
    }
    return out;
  });
});

class SelectionRepository {
  SelectionRepository(this._db);
  final AppDatabase _db;

  /// Creates the selection when [id] is null, otherwise updates it.
  Future<void> save({
    String? id,
    required String jobId,
    required String kind,
    String? roomName,
    String? product,
    String? brand,
    String? colorName,
    String? colorCode,
    String? finish,
    String? quantity,
    String? notes,
    String? recordedBy,
  }) async {
    final fields = CustomerSelectionsCompanion(
      kind: Value(kind),
      roomName: Value(roomName),
      product: Value(product),
      brand: Value(brand),
      colorName: Value(colorName),
      colorCode: Value(colorCode),
      finish: Value(finish),
      quantity: Value(quantity),
      notes: Value(notes),
    );
    if (id == null) {
      await _db.into(_db.customerSelections).insert(
            fields.copyWith(
              id: Value(const Uuid().v4()),
              jobId: Value(jobId),
              recordedBy: Value(recordedBy),
            ),
          );
    } else {
      await (_db.update(_db.customerSelections)..where((s) => s.id.equals(id)))
          .write(
        fields.copyWith(
          updatedAt: Value(DateTime.now()),
          syncStatus: const Value('pending'),
        ),
      );
    }
  }

  Future<void> softDelete(String id) async {
    await (_db.update(_db.customerSelections)..where((s) => s.id.equals(id)))
        .write(
      CustomerSelectionsCompanion(
        deletedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }
}

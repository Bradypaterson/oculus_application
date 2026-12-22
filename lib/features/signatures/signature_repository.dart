import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';

const consentKind = 'consent';
const workAuthorizationKind = 'work_authorization';

final signatureRepositoryProvider = Provider<SignatureRepository>(
  (ref) => SignatureRepository(ref.watch(databaseProvider)),
);

/// Signed forms on one job, newest first.
final jobSignaturesProvider =
    StreamProvider.family<List<Signature>, String>((ref, jobId) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.signatures)
    ..where((s) => s.jobId.equals(jobId) & s.deletedAt.isNull())
    ..orderBy([(s) => OrderingTerm.desc(s.signedAt)]);
  return query.watch();
});

class SignatureRepository {
  SignatureRepository(this._db);
  final AppDatabase _db;

  /// Keeps the exact wording that was signed, so changing the wording in
  /// Settings later never changes a signed form.
  Future<void> add({
    required String jobId,
    required String kind,
    required String title,
    required String body,
    required String signerName,
    required String strokes,
    String? witnessedBy,
  }) async {
    await _db.into(_db.signatures).insert(
          SignaturesCompanion.insert(
            id: const Uuid().v4(),
            jobId: jobId,
            kind: kind,
            title: title,
            body: body,
            signerName: signerName,
            strokes: strokes,
            signedAt: DateTime.now(),
            witnessedBy: Value(witnessedBy),
          ),
        );
  }

  Future<void> softDelete(String id) async {
    await (_db.update(_db.signatures)..where((s) => s.id.equals(id))).write(
      SignaturesCompanion(
        deletedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
  }
}

import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'database/app_database.dart';
import 'database/database_provider.dart';

final localDataGuardProvider = Provider<LocalDataGuard>(
  (ref) => LocalDataGuard(ref.watch(databaseProvider)),
);

/// Where "already downloaded up to here" is remembered. The version is part of
/// the key: raise it when synced tables gain columns, so every device downloads
/// its rows once more and picks up the new columns.
String syncCursorKey(String table, String companyId) =>
    'sync_cursor_v10_${table}_$companyId';

/// The local database belongs to ONE company at a time.
///
/// The Supabase rules already stop a company reading another's data on the
/// server. This stops it on the phone: if a different company signs in on the
/// same device, the old company's jobs, checklists and photos are removed from
/// the device first. They are not lost, because they live on the server and come
/// back the next time that company signs in.
class LocalDataGuard {
  LocalDataGuard(this._db);
  final AppDatabase _db;

  static const _store = FlutterSecureStorage();
  static const _kCompany = 'local_data_company';
  static const _tables = [
    'jobs',
    'rooms',
    'photos',
    'job_assignments',
    'checklist_items',
    'affected_items',
    'customer_selections',
    'equipment_logs',
    'signatures',
    'moisture_readings',
  ];

  Future<void> ensure(String companyId) async {
    if (companyId.isEmpty) return;
    final stored = await _store.read(key: _kCompany);
    if (stored == companyId) return;

    // A different company (or data from before this check existed): clear it.
    await _db.wipeAll();
    try {
      final docs = await getApplicationDocumentsDirectory();
      final dir = Directory(p.join(docs.path, 'photos'));
      if (await dir.exists()) await dir.delete(recursive: true);
    } catch (_) {}

    // Forget "I already downloaded everything up to here", otherwise the
    // emptied database would never be refilled.
    for (final t in _tables) {
      if (stored != null) await _store.delete(key: syncCursorKey(t, stored));
      await _store.delete(key: syncCursorKey(t, companyId));
    }
    await _store.write(key: _kCompany, value: companyId);
  }
}

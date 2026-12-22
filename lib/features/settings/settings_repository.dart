import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

import '../../core/backend_config.dart';
import '../auth/auth_controller.dart';
import 'company_settings.dart';

class SettingsException implements Exception {
  const SettingsException(this.message);
  final String message;
  @override
  String toString() => message;
}

final settingsRepositoryProvider =
    Provider<SettingsRepository>((ref) => SettingsRepository());

/// Loads a company's lists. Order of preference:
/// 1. the company's saved version on the server,
/// 2. the copy cached on this phone (works offline),
/// 3. the built-in defaults.
class SettingsRepository {
  static const _storage = FlutterSecureStorage();
  String _key(String companyId) => 'company_settings_$companyId';

  Future<CompanySettings> load(String companyId) async {
    if (companyId.isEmpty) return CompanySettings.defaults();

    if (backendConfigured) {
      try {
        final row = await sb.Supabase.instance.client
            .from('company_settings')
            .select('data')
            .eq('company_id', companyId)
            .maybeSingle()
            .timeout(const Duration(seconds: 6));
        final settings = row == null
            ? CompanySettings.defaults()
            : CompanySettings.fromJson(
                Map<String, dynamic>.from(row['data'] as Map));
        await _cache(companyId, settings);
        return settings;
      } catch (_) {
        // Offline or server problem: fall back to the cached copy.
      }
    }

    try {
      final cached = await _storage.read(key: _key(companyId));
      if (cached != null) {
        return CompanySettings.fromJson(
            jsonDecode(cached) as Map<String, dynamic>);
      }
    } catch (_) {}
    return CompanySettings.defaults();
  }

  Future<void> save(
      String companyId, String userId, CompanySettings settings) async {
    if (backendConfigured) {
      try {
        await sb.Supabase.instance.client.from('company_settings').upsert({
          'company_id': companyId,
          'data': settings.toJson(),
          'updated_by': userId,
          'updated_at': DateTime.now().toUtc().toIso8601String(),
        });
      } on sb.PostgrestException catch (e) {
        throw SettingsException("Couldn't save: ${e.message}");
      } catch (_) {
        throw const SettingsException(
            "Can't reach the server. Settings can only be changed while online.");
      }
    }
    await _cache(companyId, settings);
  }

  /// Removes the company's custom lists so the built-in defaults apply again.
  Future<void> reset(String companyId) async {
    if (backendConfigured) {
      try {
        await sb.Supabase.instance.client
            .from('company_settings')
            .delete()
            .eq('company_id', companyId);
      } on sb.PostgrestException catch (e) {
        throw SettingsException("Couldn't reset: ${e.message}");
      } catch (_) {
        throw const SettingsException(
            "Can't reach the server. Settings can only be changed while online.");
      }
    }
    try {
      await _storage.delete(key: _key(companyId));
    } catch (_) {}
  }

  Future<void> _cache(String companyId, CompanySettings s) async {
    try {
      await _storage.write(key: _key(companyId), value: jsonEncode(s.toJson()));
    } catch (_) {}
  }
}

final settingsProvider =
    AsyncNotifierProvider<SettingsController, CompanySettings>(
        SettingsController.new);

class SettingsController extends AsyncNotifier<CompanySettings> {
  @override
  Future<CompanySettings> build() {
    final companyId =
        ref.watch(authControllerProvider.select((s) => s.user?.companyId)) ??
            '';
    return ref.read(settingsRepositoryProvider).load(companyId);
  }

  Future<void> save(CompanySettings settings) async {
    final user = ref.read(authControllerProvider).user!;
    await ref
        .read(settingsRepositoryProvider)
        .save(user.companyId, user.id, settings);
    state = AsyncData(settings);
  }

  Future<void> resetToDefaults() async {
    final now = state.value;
    // Resetting the lists must not touch pay periods or signed wording.
    if (now != null) {
      await save(CompanySettings.defaults()
          .copyWith(pay: now.pay, forms: now.forms));
      return;
    }
    final user = ref.read(authControllerProvider).user!;
    await ref.read(settingsRepositoryProvider).reset(user.companyId);
    state = AsyncData(CompanySettings.defaults());
  }
}

import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// Prefixed because Supabase also defines a class called AuthException.
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

import 'auth_repository.dart';
import 'user_role.dart';

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client);

  final sb.SupabaseClient _client;

  static const _storage = FlutterSecureStorage();
  static const _kProfileCache = 'cached_profile';

  /// Supabase logs in with an email. Staff type a short username, so we turn
  /// "johns" into "johns@oculus.internal". The manage-users server function
  /// uses the same domain when it creates accounts, so keep them in sync.
  /// Anything that already contains an "@" is used as-is.
  static const emailDomain = 'oculus.internal';

  String _toEmail(String username) {
    final u = username.trim().toLowerCase();
    return u.contains('@') ? u : '$u@$emailDomain';
  }

  @override
  Future<AppUser> signIn(String username, String password) async {
    try {
      final res = await _client.auth.signInWithPassword(
        email: _toEmail(username),
        password: password,
      );
      final user = res.user;
      if (user == null) {
        throw const AuthException('Sign-in failed. Please try again.');
      }
      return await _loadProfile(user.id);
    } on AuthException {
      await _client.auth.signOut(scope: sb.SignOutScope.local);
      rethrow;
    } on sb.AuthException catch (e) {
      final msg = e.message.toLowerCase();
      if (msg.contains('invalid login credentials')) {
        throw const AuthException('Incorrect username or password.');
      }
      if (msg.contains('banned')) {
        throw const AuthException('This account has been deactivated.');
      }
      // Anything else (bad API key, rate limit...) is shown as it is, so
      // real problems are never disguised as a wrong password.
      throw AuthException('${e.message} (code ${e.statusCode})');
    } on sb.PostgrestException catch (e) {
      await _client.auth.signOut(scope: sb.SignOutScope.local);
      throw AuthException(
          'Signed in, but your profile could not be loaded: ${e.message}');
    } catch (_) {
      throw const AuthException(
          "Can't reach the server. The first sign-in needs a connection.");
    }
  }

  @override
  Future<AppUser?> restoreSession() async {
    // Supabase keeps the session on the device, so this works offline.
    final session = _client.auth.currentSession;
    if (session == null) return null;
    final uid = session.user.id;

    try {
      return await _loadProfile(uid).timeout(const Duration(seconds: 5));
    } on AuthException {
      // Deactivated while signed in: end the session, don't use the cache.
      await signOut();
      return null;
    } catch (_) {
      // Offline (e.g. a basement): use the profile saved at last sign-in.
      final cached = await _storage.read(key: _kProfileCache);
      if (cached == null) return null;
      final row = jsonDecode(cached) as Map<String, dynamic>;
      return row['id'] == uid ? _fromRow(row) : null;
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _client.auth.signOut(scope: sb.SignOutScope.local);
    } catch (_) {}
    await _storage.delete(key: _kProfileCache);
  }

  @override
  Future<void> changePassword({
    required String current,
    required String next,
  }) async {
    final email = _client.auth.currentUser?.email;
    if (email == null) throw const AuthException('Please sign in again.');
    try {
      // Prove it is really them, not someone holding an unlocked phone.
      await _client.auth.signInWithPassword(email: email, password: current);
    } on sb.AuthException catch (e) {
      throw AuthException(
        e.message.toLowerCase().contains('invalid login credentials')
            ? 'Your current password is not right.'
            : e.message,
      );
    } catch (_) {
      throw const AuthException("Can't reach the server. Check your connection.");
    }
    try {
      await _client.auth.updateUser(sb.UserAttributes(password: next));
    } on sb.AuthException catch (e) {
      throw AuthException(e.message);
    } catch (_) {
      throw const AuthException("Can't reach the server. Check your connection.");
    }
    try {
      // Anyone still signed in with the old password on another device is out.
      await _client.auth.signOut(scope: sb.SignOutScope.others);
    } catch (_) {}
  }

  Future<AppUser> _loadProfile(String uid) async {
    final row = await _client
        .from('profiles')
        .select('*, companies(name)')
        .eq('id', uid)
        .single();
    if (row['active'] == false) {
      throw const AuthException('This account has been deactivated.');
    }
    await _storage.write(key: _kProfileCache, value: jsonEncode(row));
    return _fromRow(row);
  }

  AppUser _fromRow(Map<String, dynamic> row) {
    final company = row['companies'];
    return AppUser(
      id: row['id'] as String,
      username: row['username'] as String,
      displayName: row['display_name'] as String,
      role: UserRole.fromDb(row['role'] as String?),
      companyId: (row['company_id'] as String?) ?? '',
      companyName: company is Map ? (company['name'] as String? ?? '') : '',
      isPlatformAdmin: row['is_platform_admin'] == true,
    );
  }
}

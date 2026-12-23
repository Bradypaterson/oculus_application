import 'dart:convert';
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;
// Prefixed because Supabase also defines a class called AuthException.
import 'package:supabase_flutter/supabase_flutter.dart' as sb;
import 'package:uuid/uuid.dart';

import '../users/user_admin_repository.dart';
import 'auth_repository.dart';
import 'user_role.dart';

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client);

  final sb.SupabaseClient _client;

  static const _storage = FlutterSecureStorage();
  static const _kProfileCache = 'cached_profile';

  /// Private storage bucket for profile photos.
  static const avatarBucket = 'avatars';

  /// People sign in with their email. Accounts made before that sign in with a
  /// username, stored as "johns@oculus.internal" (the manage-users server
  /// function uses the same domain), so anything without an "@" is treated as
  /// one of those.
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
        throw AuthException(
          username.contains('@')
              ? 'Incorrect email or password.'
              : 'Incorrect sign-in or password. Try your email address.',
        );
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
    } on sb.PostgrestException catch (e) {
      // The server answered and there is no such account any more (PGRST116 is
      // "no rows"), or the login was ended: don't use the cache for those.
      if (e.code == 'PGRST116' || _client.auth.currentSession == null) {
        await signOut();
        return null;
      }
      return _cachedProfile(uid);
    } catch (_) {
      // Offline (e.g. a basement): use the profile saved at last sign-in.
      return _cachedProfile(uid);
    }
  }

  Future<AppUser?> _cachedProfile(String uid) async {
    final cached = await _storage.read(key: _kProfileCache);
    if (cached == null) return null;
    final row = jsonDecode(cached) as Map<String, dynamic>;
    return row['id'] == uid ? _fromRow(row) : null;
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
    // Ask the server: the login changes when the username does, and the copy on
    // this phone may be older.
    var email = _client.auth.currentUser?.email;
    try {
      email = (await _client.auth.getUser()).user?.email ?? email;
    } catch (_) {}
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

  /// Whose code was already accepted. A code works once, so if the new password
  /// is then refused, trying another one must not ask for the code again.
  String? _codeAcceptedFor;

  @override
  Future<void> sendResetCode(String email) async {
    _codeAcceptedFor = null;
    try {
      await _client.auth.resetPasswordForEmail(email);
    } on sb.AuthException catch (e) {
      final msg = e.message.toLowerCase();
      if (msg.contains('not authorized')) {
        throw const AuthException(
            "Reset emails aren't set up yet. Ask your owner or manager to "
            'reset your password.');
      }
      if (msg.contains('rate limit')) {
        throw const AuthException(
            'Too many emails sent just now. Try again in a while.');
      }
      // Includes "you can only request this after 45 seconds".
      throw AuthException(e.message);
    } catch (_) {
      throw const AuthException("Can't reach the server. Check your connection.");
    }
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String code,
    required String next,
  }) async {
    if (_codeAcceptedFor != email || _client.auth.currentSession == null) {
      try {
        await _client.auth.verifyOTP(
          email: email,
          token: code,
          type: sb.OtpType.recovery,
        );
        _codeAcceptedFor = email;
      } on sb.AuthException catch (e) {
        final msg = e.message.toLowerCase();
        if (msg.contains('expired') || msg.contains('invalid')) {
          throw const AuthException(
              'That code is wrong or too old. Check it, or send a new one.');
        }
        if (msg.contains('banned')) {
          throw const AuthException('This account has been deactivated.');
        }
        throw AuthException(e.message);
      } catch (_) {
        throw const AuthException(
            "Can't reach the server. Check your connection.");
      }
    }
    try {
      await _client.auth.updateUser(sb.UserAttributes(password: next));
    } on sb.AuthException catch (e) {
      throw AuthException(e.message);
    } catch (_) {
      throw const AuthException("Can't reach the server. Check your connection.");
    }
    _codeAcceptedFor = null;
    try {
      // Every phone signed in with the old password is out, this one included.
      await _client.auth.signOut(scope: sb.SignOutScope.global);
    } catch (_) {}
  }

  @override
  Future<AppUser> updateProfile(ProfileChanges changes) => _saveProfile({
        if (changes.displayName != null) 'display_name': changes.displayName,
        if (changes.username != null) 'username': changes.username,
        if (changes.phone != null) 'phone': changes.phone,
        if (changes.email != null) 'email': changes.email,
      });

  @override
  Future<AppUser> setProfilePhoto(String? filePath) async {
    if (filePath == null) return _saveProfile({'avatar_path': null});

    final uid = _client.auth.currentUser?.id;
    if (uid == null) throw const AuthException('Please sign in again.');

    final bucket = _client.storage.from(avatarBucket);
    final String path;
    try {
      final row = await _client
          .from('profiles')
          .select('company_id')
          .eq('id', uid)
          .single();
      final ext = p.extension(filePath).toLowerCase();
      final type = switch (ext) {
        '.png' => 'image/png',
        '.webp' => 'image/webp',
        '.heic' => 'image/heic',
        _ => 'image/jpeg',
      };
      // A new name every time, so no phone keeps showing the old picture.
      path = '${row['company_id']}/$uid/${const Uuid().v4()}'
          '${type == 'image/jpeg' ? '.jpg' : ext}';
      await bucket.upload(
        path,
        File(filePath),
        fileOptions: sb.FileOptions(contentType: type),
      );
    } on sb.StorageException catch (e) {
      throw AuthException('Could not upload the photo: ${e.message}');
    } catch (_) {
      throw const AuthException(
          "Couldn't upload the photo. Check your connection.");
    }

    try {
      return await _saveProfile({'avatar_path': path});
    } on AuthException {
      try {
        await bucket.remove([path]);
      } catch (_) {}
      rethrow;
    }
  }

  Future<AppUser> _saveProfile(Map<String, dynamic> changes) async {
    try {
      await UserAdminRepository().updateOwnProfile(changes);
    } on UserAdminException catch (e) {
      throw AuthException(
        e.message == 'Unknown action.'
            ? 'The manage-users function in Supabase needs updating first.'
            : e.message,
      );
    }
    final uid = _client.auth.currentUser?.id;
    if (uid == null) throw const AuthException('Please sign in again.');
    if (changes.containsKey('username') || changes.containsKey('email')) {
      try {
        await _client.auth.refreshSession(); // picks up the new login
      } catch (_) {}
    }
    try {
      return await _loadProfile(uid);
    } on AuthException {
      rethrow;
    } catch (_) {
      throw const AuthException(
          'Saved, but the new details could not be loaded. Check your '
          'connection and reopen the app.');
    }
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
      email: (row['contact_email'] as String?) ?? '',
      phone: (row['phone'] as String?) ?? '',
      avatarPath: row['avatar_path'] as String?,
      emailLogin: row['email_login'] == true,
    );
  }
}

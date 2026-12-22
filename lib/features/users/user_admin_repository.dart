import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

import '../../core/backend_config.dart';
import '../auth/user_role.dart';

class TeamMember {
  const TeamMember({
    required this.id,
    required this.username,
    required this.displayName,
    required this.role,
    required this.active,
    required this.isPlatformAdmin,
    this.email = '',
    this.phone = '',
    this.emailLogin = false,
  });

  final String id;
  final String username;
  final String displayName;
  final UserRole role;
  final bool active;
  final bool isPlatformAdmin;
  final String email;
  final String phone;

  /// False for older accounts that still sign in with their username.
  final bool emailLogin;

  /// What this person types to sign in.
  String get signInName => emailLogin ? email : username;

  factory TeamMember.fromRow(Map<String, dynamic> r) => TeamMember(
        id: r['id'] as String,
        username: r['username'] as String,
        displayName: r['display_name'] as String,
        role: UserRole.fromDb(r['role'] as String?),
        active: r['active'] != false,
        isPlatformAdmin: r['is_platform_admin'] == true,
        email: (r['contact_email'] as String?) ?? '',
        phone: (r['phone'] as String?) ?? '',
        emailLogin: r['email_login'] == true,
      );
}

class Company {
  const Company({required this.id, required this.name, required this.active});
  final String id;
  final String name;
  final bool active;
}

/// Returned once when an account is created or a password is reset.
class NewAccount {
  const NewAccount({
    required this.signInName,
    required this.password,
    required this.displayName,
    this.companyId,
    this.generated = true,
  });
  /// What the person types to sign in: their email.
  final String signInName;
  final String password;
  final String displayName;
  final String? companyId;

  /// True when the server made the password; false when the creator typed it.
  final bool generated;
}

class UserAdminException implements Exception {
  const UserAdminException(this.message);
  final String message;
  @override
  String toString() => message;
}

final userAdminRepositoryProvider =
    Provider<UserAdminRepository>((ref) => UserAdminRepository());

class UserAdminRepository {
  sb.SupabaseClient get _client {
    if (!backendConfigured) {
      throw const UserAdminException(
          'Managing users needs Supabase. Run the app with your keys.');
    }
    return sb.Supabase.instance.client;
  }

  Future<List<TeamMember>> listMembers({required String companyId}) async {
    try {
      final rows = await _client
          .from('profiles')
          .select()
          .eq('company_id', companyId)
          .order('display_name');
      return [for (final r in rows) TeamMember.fromRow(r)];
    } on UserAdminException {
      rethrow;
    } catch (_) {
      throw const UserAdminException("Couldn't load the team. Check your connection.");
    }
  }

  Future<List<Company>> listCompanies() async {
    try {
      final rows = await _client.from('companies').select().order('name');
      return [
        for (final r in rows)
          Company(
            id: r['id'] as String,
            name: r['name'] as String,
            active: r['active'] != false,
          ),
      ];
    } on UserAdminException {
      rethrow;
    } catch (_) {
      throw const UserAdminException("Couldn't load companies. Check your connection.");
    }
  }

  Future<NewAccount> createUser({
    required String firstName,
    required String lastName,
    required String email,
    String? password,
    required UserRole role,
    required String companyId,
  }) async {
    final d = await _call({
      'action': 'create_user',
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      if (password != null && password.isNotEmpty) 'password': password,
      'role': role.dbValue,
      'company_id': companyId,
    });
    return _account(d);
  }

  Future<NewAccount> createCompany({
    required String companyName,
    required String ownerFirstName,
    required String ownerLastName,
    required String ownerEmail,
    String? ownerPassword,
  }) async {
    final d = await _call({
      'action': 'create_company',
      'company_name': companyName,
      'first_name': ownerFirstName,
      'last_name': ownerLastName,
      'email': ownerEmail,
      if (ownerPassword != null && ownerPassword.isNotEmpty)
        'password': ownerPassword,
    });
    return _account(d);
  }

  /// Sets [password], or lets the server make a temporary one when it is null.
  Future<NewAccount> resetPassword(
    String userId,
    String displayName, {
    String? password,
  }) async {
    final d = await _call({
      'action': 'reset_password',
      'user_id': userId,
      if (password != null) 'password': password,
    });
    // An older server function ignores the typed password and makes its own.
    // What it returns is always the one that works, so show that.
    return NewAccount(
      signInName: (d['sign_in'] ?? d['username']) as String,
      password: d['password'] as String,
      displayName: displayName,
      generated: d['password'] != password,
    );
  }

  /// Changes someone else's details. A new email also becomes their sign-in.
  Future<void> updateUser(
    String userId, {
    String? displayName,
    String? email,
    String? phone,
  }) async {
    await _call({
      'action': 'update_user',
      'user_id': userId,
      if (displayName != null) 'display_name': displayName,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
    });
  }

  /// Deletes an account for good. Platform admin only.
  Future<void> deleteUser(String userId) async {
    await _call({'action': 'delete_user', 'user_id': userId});
  }

  /// Deletes a company with all its people, jobs and photos, for good.
  /// Platform admin only. [confirmName] must match the company's name.
  Future<void> deleteCompany(String companyId, String confirmName) async {
    await _call({
      'action': 'delete_company',
      'company_id': companyId,
      'confirm_name': confirmName,
    });
  }

  Future<void> setActive(String userId, bool active) async {
    await _call({'action': 'set_active', 'user_id': userId, 'active': active});
  }

  /// Changes the signed-in person's own profile. Only the keys in [changes]
  /// are touched: display_name, username, phone, email, avatar_path. The server
  /// decides what this person may change.
  Future<void> updateOwnProfile(Map<String, dynamic> changes) async {
    await _call({'action': 'update_own_profile', ...changes});
  }

  NewAccount _account(Map<String, dynamic> d) => NewAccount(
        signInName: (d['sign_in'] ?? d['username']) as String,
        password: d['password'] as String,
        displayName: (d['display_name'] as String?) ?? '',
        companyId: d['company_id'] as String?,
        generated: d['generated'] != false,
      );

  Future<Map<String, dynamic>> _call(Map<String, dynamic> body) async {
    try {
      final res = await _client.functions.invoke('manage-users', body: body);
      final data = res.data;
      if (data is Map<String, dynamic>) return data;
      throw const UserAdminException('Unexpected response from the server.');
    } on sb.FunctionException catch (e) {
      final details = e.details;
      if (details is Map && details['error'] is String) {
        throw UserAdminException(details['error'] as String);
      }
      throw UserAdminException(
          'The server could not do that (error ${e.status}). Is the manage-users function deployed?');
    } on UserAdminException {
      rethrow;
    } catch (_) {
      throw const UserAdminException("Can't reach the server. Check your connection.");
    }
  }
}

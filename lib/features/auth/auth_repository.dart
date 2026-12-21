import 'user_role.dart';

class AppUser {
  const AppUser({
    required this.id,
    required this.username,
    required this.displayName,
    required this.role,
    this.companyId = '',
    this.companyName = '',
    this.isPlatformAdmin = false,
  });

  final String id;
  final String username;
  final String displayName;
  final UserRole role;
  final String companyId;
  final String companyName;

  /// True only for the person who runs the whole platform (creates companies).
  final bool isPlatformAdmin;
}

class AuthException implements Exception {
  const AuthException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// The app talks only to this interface. Two implementations exist:
/// [SupabaseAuthRepository] (real) and [DevAuthRepository] (fake accounts,
/// used automatically when no Supabase keys are supplied).
abstract class AuthRepository {
  Future<AppUser> signIn(String username, String password);

  /// Returns the signed-in user from a saved session, or null.
  /// Must work offline for a user who has signed in before.
  Future<AppUser?> restoreSession();

  Future<void> signOut();

  /// Changes the signed-in person's own password. Throws [AuthException] if the
  /// current password is wrong or the server refuses the new one.
  Future<void> changePassword({required String current, required String next});
}

/// TEMPORARY development accounts so you can test roles with no backend.
/// Hardcoded passwords are NOT secure. Delete this before real use.
class DevAuthRepository implements AuthRepository {
  static const _accounts = <String, ({String password, AppUser user})>{
    'boss': (
      password: 'boss123',
      user: AppUser(
        id: 'dev-1',
        username: 'boss',
        displayName: 'Owner',
        role: UserRole.owner,
        companyId: 'dev-company',
        companyName: 'Dev Company',
        isPlatformAdmin: true,
      ),
    ),
    'estimator': (
      password: 'est123',
      user: AppUser(
        id: 'dev-2',
        username: 'estimator',
        displayName: 'Estimator',
        role: UserRole.manager,
        companyId: 'dev-company',
        companyName: 'Dev Company',
      ),
    ),
    'lead': (
      password: 'lead123',
      user: AppUser(
        id: 'dev-3',
        username: 'lead',
        displayName: 'Crew Lead',
        role: UserRole.manager,
        companyId: 'dev-company',
        companyName: 'Dev Company',
      ),
    ),
    'tech': (
      password: 'tech123',
      user: AppUser(
        id: 'dev-4',
        username: 'tech',
        displayName: 'Technician',
        role: UserRole.employee,
        companyId: 'dev-company',
        companyName: 'Dev Company',
      ),
    ),
  };

  @override
  Future<AppUser> signIn(String username, String password) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final account = _accounts[username.toLowerCase()];
    if (account == null || account.password != password) {
      throw const AuthException('Incorrect username or password.');
    }
    return account.user;
  }

  /// Dev accounts don't keep a session between app launches.
  @override
  Future<AppUser?> restoreSession() async => null;

  @override
  Future<void> signOut() async {}

  @override
  Future<void> changePassword({
    required String current,
    required String next,
  }) async {
    throw const AuthException("Dev accounts can't change their password.");
  }
}

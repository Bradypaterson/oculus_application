import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

import '../../core/backend_config.dart';
import '../../data/local_data_guard.dart';
import 'auth_repository.dart';
import 'supabase_auth_repository.dart';

enum AuthStatus { checking, signedOut, signedIn }

class AuthState {
  const AuthState({
    this.status = AuthStatus.checking,
    this.user,
    this.error,
    this.busy = false,
    this.savedUsername,
  });

  final AuthStatus status;
  final AppUser? user;
  final String? error;
  final bool busy;

  /// Last username that signed in, used to prefill the login form.
  final String? savedUsername;
}

/// Real backend when Supabase keys are supplied, fake dev accounts otherwise.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  if (backendConfigured) {
    return SupabaseAuthRepository(Supabase.instance.client);
  }
  return DevAuthRepository();
});

final authControllerProvider =
    NotifierProvider<AuthController, AuthState>(AuthController.new);

class AuthController extends Notifier<AuthState> {
  static const _storage = FlutterSecureStorage();
  static const _kSavedUsername = 'saved_username';
  static const _kKeepSignedIn = 'keep_signed_in';

  AuthRepository get _repo => ref.read(authRepositoryProvider);

  @override
  AuthState build() {
    _restore();
    return const AuthState();
  }

  /// On app start: if "Keep me signed in" was ticked, go straight in.
  Future<void> _restore() async {
    final saved = await _storage.read(key: _kSavedUsername);
    final keep = await _storage.read(key: _kKeepSignedIn) == 'true';

    AppUser? user;
    if (keep) {
      user = await _repo.restoreSession();
      if (user != null) await _guardLocalData(user);
    } else {
      await _repo.signOut();
    }

    state = AuthState(
      status: user == null ? AuthStatus.signedOut : AuthStatus.signedIn,
      user: user,
      savedUsername: saved,
    );
  }

  Future<void> signIn(
    String username,
    String password, {
    required bool keepSignedIn,
  }) async {
    state = AuthState(
      status: AuthStatus.signedOut,
      busy: true,
      savedUsername: state.savedUsername,
    );
    try {
      final user = await _repo.signIn(username.trim(), password);
      await _guardLocalData(user);
      await _storage.write(key: _kSavedUsername, value: user.username);
      await _storage.write(
        key: _kKeepSignedIn,
        value: keepSignedIn ? 'true' : 'false',
      );
      state = AuthState(
        status: AuthStatus.signedIn,
        user: user,
        savedUsername: user.username,
      );
    } on AuthException catch (e) {
      state = AuthState(
        status: AuthStatus.signedOut,
        error: e.message,
        savedUsername: state.savedUsername,
      );
    } catch (_) {
      state = AuthState(
        status: AuthStatus.signedOut,
        error: 'Something went wrong. Please try again.',
        savedUsername: state.savedUsername,
      );
    }
  }

  /// Clears the device's local data if it belongs to a different company.
  Future<void> _guardLocalData(AppUser user) async {
    try {
      await ref.read(localDataGuardProvider).ensure(user.companyId);
    } catch (_) {
      // Never block sign-in on this.
    }
  }

  Future<void> signOut() async {
    await _repo.signOut();
    await _storage.delete(key: _kKeepSignedIn);
    state = AuthState(
      status: AuthStatus.signedOut,
      savedUsername: state.savedUsername,
    );
  }
}

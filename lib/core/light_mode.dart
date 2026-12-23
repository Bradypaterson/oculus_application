import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const _store = FlutterSecureStorage();
const _key = 'light_mode';

/// Read before the app is drawn, so it never opens in the wrong colors.
Future<bool> loadLightMode() async {
  try {
    final saved =
        await _store.read(key: _key).timeout(const Duration(seconds: 2));
    return saved == 'true';
  } catch (_) {
    return false; // Unreadable: dark, as always.
  }
}

/// What was saved when the app opened. Set in main().
final savedLightModeProvider = Provider<bool>((ref) => false);

/// Light or dark. Belongs to this phone, so the sign-in screen follows it too.
final lightModeProvider =
    NotifierProvider<LightModeController, bool>(LightModeController.new);

class LightModeController extends Notifier<bool> {
  @override
  bool build() => ref.watch(savedLightModeProvider);

  Future<void> set(bool light) async {
    state = light;
    try {
      await _store.write(key: _key, value: '$light');
    } catch (_) {
      // Still changes now. It just won't be remembered next time.
    }
  }
}

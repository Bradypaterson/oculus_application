import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

import 'core/app_theme.dart';
import 'core/backend_config.dart';
import 'core/light_mode.dart';
import 'features/auth/auth_controller.dart';
import 'features/auth/login_screen.dart';
import 'features/home/home_screen.dart';
import 'features/notifications/job_alerts.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (backendConfigured) {
    await Supabase.initialize(
      url: supabaseUrl,
      // In supabase_flutter 3.x this parameter is renamed `publishableKey`.
      publishableKey: supabaseKey,
    );
  }

  final light = await loadLightMode();
  runApp(
    ProviderScope(
      overrides: [savedLightModeProvider.overrideWithValue(light)],
      child: const Mendstead(),
    ),
  );
}

class Mendstead extends ConsumerWidget {
  const Mendstead({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);
    final light = ref.watch(lightModeProvider);
    // Someone signed out: drop their reminders.
    ref.listen(authControllerProvider.select((s) => s.user?.id), (before, now) {
      if (before != null && now != before) ref.read(jobAlertsProvider).clear();
    });

    final Widget home = switch (auth.status) {
      AuthStatus.checking =>
        const Scaffold(body: Center(child: CircularProgressIndicator())),
      AuthStatus.signedOut => const LoginScreen(),
      AuthStatus.signedIn => const HomeScreen(),
    };

    return MaterialApp(
      title: 'Mendstead',
      theme: buildAppTheme(light: light),
      // The phone's clock and battery icons: dark on light, light on dark.
      builder: (_, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value:
            light ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
        child: child!,
      ),
      home: home,
    );
  }
}

import 'package:material_ui/material_ui.dart';

/// The app's colors. Change them here and every screen follows.
abstract final class AppColors {
  static const background = Color(0xFF111827);
  static const panel = Color(0xFF1C2838); // cards, header, bottom bar
  static const panelHigh = Color(0xFF2A3849); // chips, search box
  static const border = Color(0xFF3A4A5E);

  static const text = Color(0xFFF3F6FA);
  static const textMuted = Color(0xFFA9B6C6);

  static const yellow = Color(0xFFFFD200);
  static const teal = Color(0xFF2BC4DE);
  static const green = Color(0xFF4ADE80);

  /// Red text on a dark background. Solid red areas use emergencyColor.
  static const alert = Color(0xFFFF7A70);
}

ThemeData buildAppTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.teal,
    brightness: Brightness.dark,
  ).copyWith(
    primary: AppColors.teal,
    onPrimary: const Color(0xFF06222A),
    primaryContainer: const Color(0xFF174657),
    onPrimaryContainer: const Color(0xFFE3F7FB),
    secondary: AppColors.yellow,
    onSecondary: const Color(0xFF241D00),
    secondaryContainer: const Color(0xFF2F5163),
    onSecondaryContainer: AppColors.text,
    error: AppColors.alert,
    onError: const Color(0xFF3A0703),
    surface: AppColors.background,
    onSurface: AppColors.text,
    onSurfaceVariant: AppColors.textMuted,
    surfaceContainerLowest: const Color(0xFF0C121E),
    surfaceContainerLow: AppColors.panel,
    surfaceContainer: AppColors.panel,
    surfaceContainerHigh: const Color(0xFF233142),
    surfaceContainerHighest: AppColors.panelHigh,
    outline: const Color(0xFF6B7D92),
    outlineVariant: AppColors.border,
    surfaceTint: Colors.transparent,
  );

  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.background,
    cardTheme: CardThemeData(
      color: AppColors.panel,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.border),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.yellow,
      foregroundColor: Color(0xFF241D00),
    ),
  );
}

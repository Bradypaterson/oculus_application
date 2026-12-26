import 'package:material_ui/material_ui.dart';

import 'page_background.dart';

/// The app's colors, in a dark and a light set. Change them here and every
/// screen follows. In a screen: `AppColors.of(context).panel`.
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.background,
    required this.bar,
    required this.barBorder,
    required this.panel,
    required this.panelHigh,
    required this.border,
    required this.text,
    required this.textMuted,
    required this.accent,
    required this.teal,
    required this.green,
    required this.alert,
  });

  /// The logo's green, on light backgrounds and the app icon.
  static const brandGreen = Color(0xFF014217);

  /// The app's yellow, for solid buttons and outlines. The same in both sets.
  /// Yellow words and icons use [accent], because yellow on white can't be read.
  static const yellow = Color(0xFFFFD200);

  /// Words and icons on top of [yellow].
  static const onYellow = Color(0xFF241D00);

  static const dark = AppColors(
    background: Color(0xFF181818),
    bar: Color(0xFF17222F),
    barBorder: Color(0xFF33455A),
    panel: Color(0xFF292A2C),
    panelHigh: Color(0xFF38393C),
    border: Color(0xFF46484B),
    text: Color(0xFFF4F5F6),
    textMuted: Color(0xFFB3B6BA),
    accent: yellow,
    teal: Color(0xFF2BC4DE),
    green: Color(0xFF4ADE80),
    alert: Color(0xFFFF7A70),
  );

  static const light = AppColors(
    background: Color(0xFFF1F4F8),
    bar: Color(0xFFE1E8F0),
    barBorder: Color(0xFFC3CEDA),
    panel: Color(0xFFFFFFFF),
    panelHigh: Color(0xFFE6EBF1),
    border: Color(0xFFCBD5E0),
    text: Color(0xFF111827),
    textMuted: Color(0xFF4B5A6B),
    accent: Color(0xFF7A5C00),
    teal: Color(0xFF0B6E82),
    green: Color(0xFF116B31),
    alert: Color(0xFFB42318),
  );

  static AppColors of(BuildContext context) =>
      Theme.of(context).extension<AppColors>() ?? dark;

  final Color background;
  final Color bar; // bottom bar
  final Color barBorder;
  final Color panel; // cards, search box
  final Color panelHigh; // chips
  final Color border;
  final Color text;
  final Color textMuted;

  /// Yellow words and icons.
  final Color accent;
  final Color teal;
  final Color green;

  /// Red words. Solid red areas use emergencyColor.
  final Color alert;

  @override
  AppColors copyWith({
    Color? background,
    Color? bar,
    Color? barBorder,
    Color? panel,
    Color? panelHigh,
    Color? border,
    Color? text,
    Color? textMuted,
    Color? accent,
    Color? teal,
    Color? green,
    Color? alert,
  }) =>
      AppColors(
        background: background ?? this.background,
        bar: bar ?? this.bar,
        barBorder: barBorder ?? this.barBorder,
        panel: panel ?? this.panel,
        panelHigh: panelHigh ?? this.panelHigh,
        border: border ?? this.border,
        text: text ?? this.text,
        textMuted: textMuted ?? this.textMuted,
        accent: accent ?? this.accent,
        teal: teal ?? this.teal,
        green: green ?? this.green,
        alert: alert ?? this.alert,
      );

  /// Fades from one set to the other when the setting changes.
  @override
  AppColors lerp(covariant AppColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      background: mix(background, other.background),
      bar: mix(bar, other.bar),
      barBorder: mix(barBorder, other.barBorder),
      panel: mix(panel, other.panel),
      panelHigh: mix(panelHigh, other.panelHigh),
      border: mix(border, other.border),
      text: mix(text, other.text),
      textMuted: mix(textMuted, other.textMuted),
      accent: mix(accent, other.accent),
      teal: mix(teal, other.teal),
      green: mix(green, other.green),
      alert: mix(alert, other.alert),
    );
  }
}

/// A status color used for words. Darker in the light version, so orange and
/// green can still be read on white.
Color readableOn(BuildContext context, Color color) =>
    Theme.of(context).brightness == Brightness.light
        ? Color.lerp(color, Colors.black, 0.45)!
        : color;

/// The app's name, thin and slanted. Only for big text: at reading sizes it is
/// too faint to see on site.
const mendsteadNameStyle = TextStyle(
  fontFamily: 'MendsteadSans',
  fontWeight: FontWeight.w100,
  fontStyle: FontStyle.italic,
);

ThemeData buildAppTheme({required bool light}) {
  final c = light ? AppColors.light : AppColors.dark;
  final base = ColorScheme.fromSeed(
    seedColor: AppColors.dark.teal,
    brightness: light ? Brightness.light : Brightness.dark,
  );
  final scheme = light
      ? base.copyWith(
          primary: c.teal,
          onPrimary: Colors.white,
          primaryContainer: const Color(0xFFCDEDF4),
          onPrimaryContainer: const Color(0xFF06303A),
          secondary: c.accent,
          onSecondary: Colors.white,
          secondaryContainer: const Color(0xFFCFE5ED),
          onSecondaryContainer: c.text,
          error: c.alert,
          onError: Colors.white,
          surface: c.background,
          onSurface: c.text,
          onSurfaceVariant: c.textMuted,
          surfaceContainerLowest: Colors.white,
          surfaceContainerLow: c.panel,
          surfaceContainer: c.panel,
          surfaceContainerHigh: const Color(0xFFF7F9FB),
          surfaceContainerHighest: c.panelHigh,
          outline: const Color(0xFF66778B),
          outlineVariant: c.border,
          surfaceTint: Colors.transparent,
        )
      : base.copyWith(
          primary: c.teal,
          onPrimary: const Color(0xFF06222A),
          primaryContainer: const Color(0xFF174657),
          onPrimaryContainer: const Color(0xFFE3F7FB),
          secondary: AppColors.yellow,
          onSecondary: AppColors.onYellow,
          secondaryContainer: const Color(0xFF2F5163),
          onSecondaryContainer: c.text,
          error: c.alert,
          onError: const Color(0xFF3A0703),
          surface: c.background,
          onSurface: c.text,
          onSurfaceVariant: c.textMuted,
          surfaceContainerLowest: const Color(0xFF101010),
          surfaceContainerLow: c.panel,
          surfaceContainer: c.panel,
          surfaceContainerHigh: const Color(0xFF303134),
          surfaceContainerHighest: c.panelHigh,
          outline: const Color(0xFF85888D),
          outlineVariant: c.border,
          surfaceTint: Colors.transparent,
        );

  return ThemeData(
    fontFamily: 'MendsteadSans',
    // The smallest words, one size up so they read on site.
    textTheme: const TextTheme(
      bodySmall: TextStyle(fontSize: 13),
      labelSmall: TextStyle(fontSize: 12),
    ),
    colorScheme: scheme,
    extensions: [c],
    // PageBackground paints behind each page instead.
    scaffoldBackgroundColor: Colors.transparent,
    pageTransitionsTheme: PageTransitionsTheme(
      builders: {
        for (final e in const PageTransitionsTheme().builders.entries)
          e.key: BackgroundPageTransitions(e.value),
      },
    ),
    // The same as the page, all the way up. In dark mode the texture shows through.
    appBarTheme: AppBarTheme(
      backgroundColor: light ? c.background : Colors.transparent,
    ),
    cardTheme: CardThemeData(
      color: c.panel,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: c.border),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.yellow,
      foregroundColor: AppColors.onYellow,
    ),
  );
}

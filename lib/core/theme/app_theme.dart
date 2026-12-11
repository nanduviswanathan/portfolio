import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Builds the light and dark [ThemeData].
///
/// Type scale (Inter):
/// - displayMedium / displaySmall: hero headline (desktop / mobile)
/// - headlineMedium / headlineSmall: section titles (desktop / mobile)
/// - titleLarge: card titles · titleMedium: roles, group names
/// - bodyLarge: lead paragraphs · bodyMedium: body · bodySmall: meta
/// - labelLarge: buttons · labelMedium: nav, chips · labelSmall: eyebrows
abstract final class AppTheme {
  static ThemeData get light => _build(AppPalette.light);
  static ThemeData get dark => _build(AppPalette.dark);

  /// Each weight is its own font file, so weights are set here rather than
  /// with `copyWith(fontWeight: ...)` in widgets (that would fake the weight).
  static TextStyle _inter(
    double size,
    FontWeight weight, {
    double height = 1.5,
    double letterSpacing = 0,
  }) => GoogleFonts.inter(
    fontSize: size,
    fontWeight: weight,
    height: height,
    letterSpacing: letterSpacing,
  );

  static TextTheme _textTheme(AppPalette p) => TextTheme(
    displayMedium: _inter(
      52,
      FontWeight.w700,
      height: 1.08,
      letterSpacing: -1.8,
    ),
    displaySmall: _inter(
      38,
      FontWeight.w700,
      height: 1.12,
      letterSpacing: -1.1,
    ),
    headlineMedium: _inter(
      34,
      FontWeight.w700,
      height: 1.18,
      letterSpacing: -0.9,
    ),
    headlineSmall: _inter(
      27,
      FontWeight.w700,
      height: 1.22,
      letterSpacing: -0.6,
    ),
    titleLarge: _inter(19, FontWeight.w600, height: 1.35, letterSpacing: -0.3),
    titleMedium: _inter(17, FontWeight.w600, height: 1.4, letterSpacing: -0.2),
    titleSmall: _inter(15, FontWeight.w600, height: 1.4),
    bodyLarge: _inter(18, FontWeight.w400, height: 1.65),
    bodyMedium: _inter(16, FontWeight.w400, height: 1.7),
    bodySmall: _inter(14, FontWeight.w400, height: 1.6),
    labelLarge: _inter(15, FontWeight.w600, height: 1.2),
    labelMedium: _inter(14, FontWeight.w500, height: 1.3),
    labelSmall: _inter(13, FontWeight.w600, height: 1.3, letterSpacing: 1.2),
  ).apply(bodyColor: p.text, displayColor: p.text);

  static ThemeData _build(AppPalette p) {
    final scheme = ColorScheme(
      brightness: p.brightness,
      primary: p.accent,
      onPrimary: p.onAccent,
      secondary: p.accent,
      onSecondary: p.onAccent,
      error: const Color(0xFFDC2626),
      onError: const Color(0xFFFFFFFF),
      surface: p.background,
      onSurface: p.text,
      onSurfaceVariant: p.textMuted,
      surfaceContainerLowest: p.background,
      surfaceContainerLow: p.surface,
      surfaceContainer: p.surfaceRaised,
      surfaceContainerHigh: p.surfaceRaised,
      surfaceContainerHighest: p.surfaceRaised,
      outline: p.borderStrong,
      outlineVariant: p.border,
      surfaceTint: Colors.transparent,
    );
    final text = _textTheme(p);
    const buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(8)),
    );
    const buttonPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 16);

    return ThemeData(
      colorScheme: scheme,
      brightness: p.brightness,
      scaffoldBackgroundColor: p.background,
      textTheme: text,
      dividerTheme: DividerThemeData(color: p.border, thickness: 1, space: 1),
      appBarTheme: AppBarTheme(
        backgroundColor: p.background,
        foregroundColor: p.text,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        shape: Border(bottom: BorderSide(color: p.border)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: p.accent,
          foregroundColor: p.onAccent,
          textStyle: text.labelLarge,
          padding: buttonPadding,
          minimumSize: const Size(0, 48),
          visualDensity: VisualDensity.standard,
          shape: buttonShape,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.text,
          side: BorderSide(color: p.borderStrong),
          textStyle: text.labelLarge,
          padding: buttonPadding,
          minimumSize: const Size(0, 48),
          visualDensity: VisualDensity.standard,
          shape: buttonShape,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.textMuted,
          textStyle: text.labelMedium,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          shape: buttonShape,
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: p.surface,
        surfaceTintColor: Colors.transparent,
        textStyle: text.labelMedium,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          side: BorderSide(color: p.border),
        ),
      ),
      tooltipTheme: TooltipThemeData(
        textStyle: text.bodySmall?.copyWith(color: p.background),
        decoration: BoxDecoration(
          color: p.text,
          borderRadius: const BorderRadius.all(Radius.circular(6)),
        ),
      ),
    );
  }
}

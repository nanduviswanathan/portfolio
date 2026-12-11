import 'package:flutter/material.dart';

/// Colour tokens for one theme. Widgets read these through
/// `Theme.of(context).colorScheme` (see [AppTheme]); this class is only the
/// source of the values.
@immutable
final class AppPalette {
  final Brightness brightness;

  /// Page background.
  final Color background;

  /// Cards and tinted sections.
  final Color surface;

  /// Chips and elements sitting on [surface].
  final Color surfaceRaised;

  /// Hairline borders and dividers.
  final Color border;

  /// Borders of outlined buttons and inputs.
  final Color borderStrong;

  final Color text;
  final Color textMuted;
  final Color accent;
  final Color onAccent;

  const AppPalette._({
    required this.brightness,
    required this.background,
    required this.surface,
    required this.surfaceRaised,
    required this.border,
    required this.borderStrong,
    required this.text,
    required this.textMuted,
    required this.accent,
    required this.onAccent,
  });

  static const AppPalette light = AppPalette._(
    brightness: Brightness.light,
    background: Color(0xFFFFFFFF),
    surface: Color(0xFFF8FAFC),
    surfaceRaised: Color(0xFFF1F5F9),
    border: Color(0xFFE2E8F0),
    borderStrong: Color(0xFFCBD5E1),
    text: Color(0xFF0F172A),
    textMuted: Color(0xFF475569),
    accent: Color(0xFF2563EB),
    onAccent: Color(0xFFFFFFFF),
  );

  static const AppPalette dark = AppPalette._(
    brightness: Brightness.dark,
    background: Color(0xFF0B0F14),
    surface: Color(0xFF111821),
    surfaceRaised: Color(0xFF18212D),
    border: Color(0xFF1F2937),
    borderStrong: Color(0xFF334155),
    text: Color(0xFFE6EDF3),
    textMuted: Color(0xFF94A3B8),
    accent: Color(0xFF60A5FA),
    onAccent: Color(0xFF0B0F14),
  );
}

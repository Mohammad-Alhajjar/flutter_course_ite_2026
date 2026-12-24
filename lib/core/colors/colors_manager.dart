import 'package:flutter/material.dart';

/// Semantic color tokens for BookNest Admin.
///
/// Screens and widgets must read colors from here (directly or through
/// [Theme.of]) and must not hardcode raw color values.
class ColorsManager {
  const ColorsManager._();

  // Brand anchors.
  static const Color forestGreen = Color(0xFF244C3B);
  static const Color deepGreen = Color(0xFF183629);
  static const Color sageGreen = Color(0xFF789B83);
  static const Color warmGold = Color(0xFFC49A59);

  // Semantic status tokens. These stay the same in both themes and are used
  // for badges and status text containers.
  static const Color success = Color(0xFF2E7D32);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFE8F5E9);
  static const Color onSuccessContainer = Color(0xFF1B5E20);

  static const Color warning = Color(0xFFED9D36);
  static const Color onWarning = Color(0xFF281800);
  static const Color warningContainer = Color(0xFFFFF3E0);
  static const Color onWarningContainer = Color(0xFF604106);

  static const Color errorColor = Color(0xFFBA1A1A);
  static const Color onErrorColor = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  static const Color info = Color(0xFF2879B8);
  static const Color onInfo = Color(0xFFFFFFFF);
  static const Color infoContainer = Color(0xFFE3F2FD);
  static const Color onInfoContainer = Color(0xFF0D47A1);

  // Page background (warm parchment in light, botanical slate in dark).
  static const Color lightBackground = Color(0xFFF6F3EC);
  static const Color darkBackground = Color(0xFF121A17);

  static const ColorScheme lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: forestGreen,
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFC0ECD5),
    onPrimaryContainer: Color(0xFF0D3728),
    secondary: Color(0xFF446650),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFE6EFE9),
    onSecondaryContainer: Color(0xFF163724),
    tertiary: Color(0xFF7A581E),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFF7EFE0),
    onTertiaryContainer: Color(0xFF432C00),
    error: errorColor,
    onError: onErrorColor,
    errorContainer: errorContainer,
    onErrorContainer: onErrorContainer,
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF202923),
    onSurfaceVariant: Color(0xFF6B756F),
    surfaceContainerLowest: lightBackground,
    surfaceContainerLow: Color(0xFFFAF8F4),
    surfaceContainer: Color(0xFFF0EDE5),
    surfaceContainerHigh: Color(0xFFE6E3DA),
    surfaceContainerHighest: Color(0xFFE6E3DA),
    outline: Color(0xFF6B756F),
    outlineVariant: Color(0xFFE5E8E3),
    inverseSurface: deepGreen,
    onInverseSurface: Color(0xFFF3F5F1),
    inversePrimary: Color(0xFFA5D0BA),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
  );

  static const ColorScheme darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFA5D0BA),
    onPrimary: Color(0xFF0D3728),
    primaryContainer: forestGreen,
    onPrimaryContainer: Color(0xFFC0ECD5),
    secondary: Color(0xFFABCFB5),
    onSecondary: Color(0xFF163724),
    secondaryContainer: Color(0xFF2F503C),
    onSecondaryContainer: Color(0xFFC6ECD0),
    tertiary: Color(0xFFEDBF7A),
    onTertiary: Color(0xFF432C00),
    tertiaryContainer: Color(0xFF5D3F04),
    onTertiaryContainer: Color(0xFFFFDDAF),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),
    surface: Color(0xFF1D2923),
    onSurface: Color(0xFFF3F5F1),
    onSurfaceVariant: Color(0xFFB2BDB5),
    surfaceContainerLowest: darkBackground,
    surfaceContainerLow: Color(0xFF18221D),
    surfaceContainer: Color(0xFF23312A),
    surfaceContainerHigh: Color(0xFF26352D),
    surfaceContainerHighest: Color(0xFF26352D),
    outline: Color(0xFF8B938D),
    outlineVariant: Color(0xFF35443B),
    inverseSurface: Color(0xFFF3F5F1),
    onInverseSurface: Color(0xFF1D2923),
    inversePrimary: Color(0xFF244C3B),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
  );

  static ColorScheme schemeOf(Brightness brightness) =>
      brightness == Brightness.light ? lightScheme : darkScheme;

  /// Accent text color for success messages.
  static Color successText(ColorScheme scheme) =>
      scheme.brightness == Brightness.light ? success : scheme.primary;

  /// Accent text color for warning messages.
  static Color warningText(ColorScheme scheme) =>
      scheme.brightness == Brightness.light
      ? onWarningContainer
      : scheme.tertiary;

  /// Accent text color for error messages.
  static Color errorText(ColorScheme scheme) =>
      scheme.brightness == Brightness.light
      ? errorColor
      : const Color(0xFFEDBF7A);

  /// Accent text color for information messages.
  static Color infoText(ColorScheme scheme) =>
      scheme.brightness == Brightness.light ? info : scheme.primary;

  /// Chart series colors, in fixed order.
  static List<Color> chartPalette(ColorScheme scheme) => <Color>[
    scheme.primary,
    sageGreen,
    warmGold,
    info,
    scheme.secondary,
    scheme.tertiary,
  ];
}

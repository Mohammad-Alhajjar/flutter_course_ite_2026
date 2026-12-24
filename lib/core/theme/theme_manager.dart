import 'package:flutter/material.dart';

import '../colors/colors_manager.dart';
import '../constants/constants_manager.dart';

/// Builds the Light and Dark Material 3 themes from centralized tokens.
class ThemeManager {
  const ThemeManager._();

  static final ThemeData lightTheme = _build(ColorsManager.lightScheme);

  static final ThemeData darkTheme = _build(ColorsManager.darkScheme);

  static ThemeData _build(ColorScheme scheme) {
    final bool isLight = scheme.brightness == Brightness.light;
    final Color background = isLight
        ? ColorsManager.lightBackground
        : ColorsManager.darkBackground;
    final Color outlineVariant = scheme.outlineVariant;
    const double radius = 8;

    final TextTheme baseText =
        ThemeData(useMaterial3: true, brightness: scheme.brightness).textTheme
            .apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface);

    final TextTheme textTheme = baseText.copyWith(
      headlineLarge: TextStyle(
        fontSize: 28,
        height: 36 / 28,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.25,
        color: scheme.onSurface,
      ),
      headlineMedium: TextStyle(
        fontSize: 22,
        height: 28 / 22,
        fontWeight: FontWeight.w600,
        color: scheme.onSurface,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        height: 24 / 18,
        fontWeight: FontWeight.w600,
        color: scheme.onSurface,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        height: 22 / 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: scheme.onSurface,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.15,
        color: scheme.onSurface,
      ),
      bodySmall: TextStyle(
        fontSize: 13,
        height: 18 / 13,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.2,
        color: scheme.onSurfaceVariant,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
        color: scheme.onSurface,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.4,
        color: scheme.onSurfaceVariant,
      ),
      labelSmall: TextStyle(
        fontSize: 12,
        height: 14 / 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        color: scheme.onSurfaceVariant,
      ),
    );

    final RoundedRectangleBorder roundedShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
    );

    final ButtonStyle primaryButtonStyle = ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.disabled)) {
          return scheme.onSurface.withValues(alpha: 0.12);
        }
        if (states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.pressed)) {
          return isLight ? ColorsManager.deepGreen : const Color(0xFF8AB49F);
        }
        return scheme.primary;
      }),
      foregroundColor: WidgetStatePropertyAll<Color>(scheme.onPrimary),
      overlayColor: WidgetStatePropertyAll<Color>(
        scheme.onPrimary.withValues(alpha: 0.08),
      ),
      elevation: const WidgetStatePropertyAll<double>(0),
      minimumSize: const WidgetStatePropertyAll<Size>(Size(0, 40)),
      padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
        EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      ),
      shape: WidgetStatePropertyAll<OutlinedBorder>(roundedShape),
      textStyle: WidgetStatePropertyAll<TextStyle?>(
        textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w500),
      ),
    );

    final ButtonStyle outlinedButtonStyle = ButtonStyle(
      foregroundColor: WidgetStatePropertyAll<Color>(scheme.onSurface),
      backgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.pressed)) {
          return scheme.surfaceContainer;
        }
        return null;
      }),
      side: WidgetStatePropertyAll<BorderSide>(
        BorderSide(color: outlineVariant),
      ),
      minimumSize: const WidgetStatePropertyAll<Size>(Size(0, 36)),
      padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
        EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      shape: WidgetStatePropertyAll<OutlinedBorder>(roundedShape),
      textStyle: WidgetStatePropertyAll<TextStyle?>(textTheme.labelLarge),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: scheme.brightness,
      colorScheme: scheme,
      fontFamily: 'Roboto',
      scaffoldBackgroundColor: background,
      canvasColor: background,
      hintColor: scheme.onSurfaceVariant,
      dividerColor: outlineVariant,
      textTheme: textTheme,
      iconTheme: IconThemeData(color: scheme.onSurfaceVariant, size: 20),
      primaryIconTheme: IconThemeData(color: scheme.onPrimary, size: 20),
      dividerTheme: DividerThemeData(
        color: outlineVariant,
        thickness: 1,
        space: 1,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(style: primaryButtonStyle),
      elevatedButtonTheme: ElevatedButtonThemeData(style: primaryButtonStyle),
      outlinedButtonTheme: OutlinedButtonThemeData(style: outlinedButtonStyle),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStatePropertyAll<Color>(scheme.primary),
          overlayColor: WidgetStatePropertyAll<Color>(
            scheme.primary.withValues(alpha: 0.08),
          ),
          minimumSize: const WidgetStatePropertyAll<Size>(Size(0, 36)),
          padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
            EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          ),
          shape: WidgetStatePropertyAll<OutlinedBorder>(roundedShape),
          textStyle: WidgetStatePropertyAll<TextStyle?>(
            textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isLight
            ? scheme.surfaceContainerLow
            : scheme.surfaceContainerHigh,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: ConstantsManager.spaceMd,
          vertical: 10,
        ),
        hintStyle: textTheme.bodySmall?.copyWith(
          color: scheme.onSurfaceVariant,
        ),
        labelStyle: textTheme.labelMedium,
        prefixIconColor: scheme.onSurfaceVariant,
        suffixIconColor: scheme.onSurfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: scheme.primary, width: 1.2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(color: ColorsManager.errorColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(
            color: ColorsManager.errorColor,
            width: 1.2,
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: isLight ? scheme.surface : scheme.surfaceContainerHigh,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: outlineVariant),
        ),
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: scheme.onSurfaceVariant,
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: isLight ? scheme.surface : scheme.surfaceContainerHigh,
        surfaceTintColor: Colors.transparent,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: outlineVariant),
        ),
        textStyle: textTheme.bodyMedium,
        menuPadding: const EdgeInsets.symmetric(
          vertical: ConstantsManager.spaceSm,
        ),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: isLight
              ? ColorsManager.deepGreen
              : scheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(6),
          border: isLight ? null : Border.all(color: outlineVariant),
        ),
        textStyle: textTheme.labelSmall?.copyWith(
          color: isLight ? Colors.white : scheme.onSurface,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        waitDuration: const Duration(milliseconds: 300),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isLight
            ? ColorsManager.deepGreen
            : scheme.surfaceContainerHigh,
        contentTextStyle: textTheme.labelLarge?.copyWith(
          color: isLight ? Colors.white : scheme.onSurface,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 4,
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        width: ConstantsManager.sidebarExpandedWidth,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.surfaceContainer,
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStatePropertyAll<Color>(
          scheme.onSurfaceVariant.withValues(alpha: 0.35),
        ),
        radius: const Radius.circular(8),
        thickness: const WidgetStatePropertyAll<double>(6),
      ),
    );
  }
}

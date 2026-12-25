import 'package:flutter/material.dart';
import '../resources/app_colors.dart';
import '../resources/app_sizes.dart';

class AppTheme {
  static ThemeData ligthTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.scaffoldLightColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.blueColor,
      brightness: Brightness.light,
    ),
    brightness: Brightness.light,
    cardTheme: CardThemeData(
      color: AppColors.cardLightColor,
      elevation: AppSizes.elevationZero,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radius16),
        side: const BorderSide(
          color: AppColors.borderLightColor,
          width: AppSizes.borderWidth,
        ),
      ),
    ),
    appBarTheme: AppBarThemeData(
      backgroundColor: AppColors.blueColor,
      foregroundColor: AppColors.textLightColor,
      elevation: AppSizes.elevationZero,
      scrolledUnderElevation: AppSizes.elevationZero,
      centerTitle: false,
      titleTextStyle: const TextStyle(
        fontSize: AppSizes.fontSize22,
        fontWeight: AppSizes.fontWeightBold,
        color: AppColors.textLightColor,
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      foregroundColor: AppColors.whiteColor,
      backgroundColor: AppColors.blueColor,
      shape: const CircleBorder(),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.blueColor,
        foregroundColor: AppColors.whiteColor,
        padding: AppSizes.paddingPage,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radius12),
        ),
        textStyle: const TextStyle(
          fontSize: AppSizes.fontSize14,
          fontWeight: AppSizes.fontWeightSemiBold,
        ),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.borderLightColor,
      thickness: AppSizes.dividerHeight,
      space: AppSizes.dividerHeight,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: AppSizes.fontSize28,
        fontWeight: AppSizes.fontWeightBold,
        color: AppColors.textLightColor,
      ),
      titleLarge: TextStyle(
        fontSize: AppSizes.fontSize22,
        fontWeight: AppSizes.fontWeightBold,
        color: AppColors.textLightColor,
      ),
      titleMedium: TextStyle(
        fontSize: AppSizes.fontSize16,
        fontWeight: AppSizes.fontWeightSemiBold,
        color: AppColors.textLightColor,
      ),
      bodyLarge: TextStyle(
        fontSize: AppSizes.fontSize16,
        color: AppColors.textLightColor,
      ),
      bodyMedium: TextStyle(
        fontSize: AppSizes.fontSize14,
        color: AppColors.textMutedLightColor,
      ),
      bodySmall: TextStyle(
        fontSize: AppSizes.fontSize12,
        color: AppColors.textMutedLightColor,
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.scaffoldDarkColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.blueColor,
      brightness: Brightness.dark,
    ),
    brightness: Brightness.dark,
    cardTheme: CardThemeData(
      color: AppColors.cardDarkColor,
      elevation: AppSizes.elevationZero,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radius16),
        side: const BorderSide(
          color: AppColors.borderDarkColor,
          width: AppSizes.borderWidth,
        ),
      ),
    ),
    appBarTheme: AppBarThemeData(
      backgroundColor: AppColors.amberColor,
      foregroundColor: AppColors.textDarkColor,
      elevation: AppSizes.elevationZero,
      scrolledUnderElevation: AppSizes.elevationZero,
      centerTitle: false,
      titleTextStyle: const TextStyle(
        fontSize: AppSizes.fontSize22,
        fontWeight: AppSizes.fontWeightBold,
        color: AppColors.textDarkColor,
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      foregroundColor: AppColors.whiteColor,
      backgroundColor: AppColors.purpleColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.blueColor,
        foregroundColor: AppColors.whiteColor,
        padding: AppSizes.paddingPage,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radius12),
        ),
        textStyle: const TextStyle(
          fontSize: AppSizes.fontSize14,
          fontWeight: AppSizes.fontWeightSemiBold,
        ),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.borderDarkColor,
      thickness: AppSizes.dividerHeight,
      space: AppSizes.dividerHeight,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: AppSizes.fontSize28,
        fontWeight: AppSizes.fontWeightBold,
        color: AppColors.textDarkColor,
      ),
      titleLarge: TextStyle(
        fontSize: AppSizes.fontSize22,
        fontWeight: AppSizes.fontWeightBold,
        color: AppColors.textDarkColor,
      ),
      titleMedium: TextStyle(
        fontSize: AppSizes.fontSize16,
        fontWeight: AppSizes.fontWeightSemiBold,
        color: AppColors.textDarkColor,
      ),
      bodyLarge: TextStyle(
        fontSize: AppSizes.fontSize16,
        color: AppColors.textDarkColor,
      ),
      bodyMedium: TextStyle(
        fontSize: AppSizes.fontSize14,
        color: AppColors.textMutedDarkColor,
      ),
      bodySmall: TextStyle(
        fontSize: AppSizes.fontSize12,
        color: AppColors.textMutedDarkColor,
      ),
    ),
  );
}

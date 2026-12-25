import 'package:flutter/material.dart';

import '../resources/app_colors.dart';
import '../resources/app_sizes.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorSchemeSeed: AppColors.blue,
    appBarTheme: AppBarThemeData(
      backgroundColor: AppColors.blue,
      foregroundColor: AppColors.whiteColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.only(
          bottomLeft: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
      ),
    ),
    textTheme: TextTheme(
      headlineMedium: TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w600,
        color: AppColors.whiteColor,
      ),
      bodyLarge: TextStyle(
        fontSize: AppSizes.fontSizeS,
        color: AppColors.blue,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(fontSize: 18, color: AppColors.greyColor),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.lightBlue,
        foregroundColor: AppColors.blue,
        shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(20)),
        fixedSize: Size(150, 50),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorSchemeSeed: AppColors.purple,
    appBarTheme: AppBarThemeData(
      backgroundColor: AppColors.purple,
      foregroundColor: AppColors.whiteColor,
    ),
    textTheme: TextTheme(
      headlineMedium: TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.w600,
        color: AppColors.whiteColor,
      ),
      bodyLarge: TextStyle(
        fontSize: AppSizes.fontSizeS,
        color: AppColors.purple,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(fontSize: 18, color: AppColors.whiteColor),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.lightPurple,
        foregroundColor: AppColors.purple,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        fixedSize: Size(150, 50),
      ),
    ),
  );
}

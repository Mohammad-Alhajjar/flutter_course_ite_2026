import 'package:flutter/material.dart';

/// Approved BookNest brand and semantic color palette.
abstract final class AppColors {
  static const Color forestGreen = Color(0xFF244C3B);
  static const Color deepGreen = Color(0xFF183629);
  static const Color sageGreen = Color(0xFF789B83);
  static const Color warmGold = Color(0xFFC49A59);

  // Light theme colors
  static const Color lightPrimary = forestGreen;
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightPrimaryContainer = Color(0xFFDCE8E1);
  static const Color lightOnPrimaryContainer = deepGreen;
  static const Color lightSecondary = sageGreen;
  static const Color lightOnSecondary = Color(0xFF121A17);
  static const Color lightBackground = Color(0xFFF6F3EC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainer = Color(0xFFEFECE4);
  static const Color lightOnSurface = Color(0xFF202923);
  static const Color lightOnSurfaceVariant = Color(0xFF5A655E);
  static const Color lightOutline = Color(0xFFE5E8E3);
  static const Color lightError = Color(0xFFBA1A1A);
  static const Color lightSuccess = Color(0xFF2E7D32);
  static const Color lightWarning = Color(0xFFA26B25);
  static const Color lightInfo = Color(0xFF2879B8);

  // Dark theme colors
  static const Color darkPrimary = sageGreen;
  static const Color darkOnPrimary = Color(0xFF121A17);
  static const Color darkPrimaryContainer = forestGreen;
  static const Color darkOnPrimaryContainer = Color(0xFFF3F5F1);
  static const Color darkSecondary = warmGold;
  static const Color darkOnSecondary = Color(0xFF121A17);
  static const Color darkBackground = Color(0xFF121A17);
  static const Color darkSurface = Color(0xFF1D2923);
  static const Color darkSurfaceContainer = Color(0xFF26352D);
  static const Color darkOnSurface = Color(0xFFF3F5F1);
  static const Color darkOnSurfaceVariant = Color(0xFFB2BDB5);
  static const Color darkOutline = Color(0xFF35443B);
  static const Color darkError = Color(0xFFD36F6F);
  static const Color darkSuccess = Color(0xFF5D9B61);
  static const Color darkWarning = Color(0xFFED9D36);
  static const Color darkInfo = Color(0xFF5192C6);
}

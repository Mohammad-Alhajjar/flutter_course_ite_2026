import 'package:flutter/material.dart';

/// Shared spacing and corner radius tokens from the BookNest design system.
abstract final class AppTokens {
  static const double spaceXs = 4;
  static const double spaceSm = 8;
  static const double space3 = 12;
  static const double spaceMd = 16;
  static const double space5 = 20;
  static const double spaceLg = 24;
  static const double spaceXl = 32;
  static const double section = 48;

  static const double radiusSm = 8;
  static const double radiusDefault = 12;
  static const double radiusMd = 16;
  static const double radiusLg = 20;
  static const double radiusXl = 24;
  static const double radiusFull = 9999;

  static const BorderRadius borderRadiusSm = BorderRadius.all(
    Radius.circular(radiusSm),
  );
  static const BorderRadius borderRadiusDefault = BorderRadius.all(
    Radius.circular(radiusDefault),
  );
  static const BorderRadius borderRadiusMd = BorderRadius.all(
    Radius.circular(radiusMd),
  );
  static const BorderRadius borderRadiusXl = BorderRadius.all(
    Radius.circular(radiusXl),
  );
}

import 'package:flutter/material.dart';

class AppSizes {
  // Spacing
  static const double space4 = 4;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space20 = 20;
  static const double space24 = 24;
  static const double space32 = 32;

  // Padding
  static const EdgeInsets paddingAll4 = EdgeInsets.all(4);
  static const EdgeInsets paddingAll12 = EdgeInsets.all(12);
  static const EdgeInsets paddingAll16 = EdgeInsets.all(16);
  static const EdgeInsets paddingAll20 = EdgeInsets.all(20);
  static const EdgeInsets paddingAll24 = EdgeInsets.all(24);
  static const EdgeInsets paddingVertical4 = EdgeInsets.symmetric(vertical: 4);
  static const EdgeInsets paddingPage = EdgeInsets.symmetric(
    horizontal: space16,
    vertical: space8,
  );

  // Radius
  static const double radius8 = 8;
  static const double radius12 = 12;
  static const double radius16 = 16;
  static const double radius24 = 24;
  static const double radiusPill = 100;

  // Component sizes
  static const double infoLabelWidth = 100;
  static const double thumbnailWidth = 76;
  static const double thumbnailHeight = 76;
  static const double detailsImageHeight = 240;
  static const double warningIconSize = 64;
  static const double emptyImageHeight = 140;
  static const double dividerHeight = 1;
  static const double borderWidth = 1;
  static const double elevationZero = 0;

  // Text
  static const double fontSize28 = 28;
  static const double fontSize22 = 22;
  static const double fontSize18 = 18;
  static const double fontSize16 = 16;
  static const double fontSize14 = 14;
  static const double fontSize12 = 12;
  static const FontWeight fontWeightBold = FontWeight.w700;
  static const FontWeight fontWeightSemiBold = FontWeight.w600;
  static const FontWeight fontWeightMedium = FontWeight.w500;
  static const int maxLines2 = 2;
}

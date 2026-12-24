import 'package:flutter/painting.dart';

/// Typography helpers used across the app.
extension TabularFigures on TextStyle {
  /// Uses tabular (equal-width) digits for numbers, dates and money.
  TextStyle get tabular =>
      copyWith(fontFeatures: const <FontFeature>[FontFeature.tabularFigures()]);
}

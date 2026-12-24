import 'package:flutter/widgets.dart';

import '../assets/assets_manager.dart';

/// EasyLocalization configuration.
class LocalizationManager {
  const LocalizationManager._();

  static const String translationsPath = AssetsManager.translationsPath;

  static const Locale english = Locale('en', 'US');
  static const Locale arabic = Locale('ar', 'SA');

  static const List<Locale> supportedLocales = <Locale>[english, arabic];
  static const Locale fallbackLocale = english;

  /// Maps a saved language code to a supported locale.
  static Locale resolveLocale(String? languageCode) =>
      languageCode == arabic.languageCode ? arabic : english;

  /// Returns the locale that follows [current] when the user switches
  /// language.
  static Locale toggled(Locale current) =>
      current.languageCode == arabic.languageCode ? english : arabic;
}

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/constants_manager.dart';

/// App-wide preferences: theme mode and language code.
///
/// Values are restored from [SharedPreferences] before the first frame so the
/// app does not flash the wrong theme.
class AppSettingsProvider extends ChangeNotifier {
  AppSettingsProvider(this._preferences)
    : _themeMode =
          _preferences.getString(ConstantsManager.themeModePrefsKey) == 'dark'
          ? ThemeMode.dark
          : ThemeMode.light,
      _languageCode =
          _preferences.getString(ConstantsManager.localeCodePrefsKey) ?? 'en';

  final SharedPreferences _preferences;

  ThemeMode _themeMode;
  String _languageCode;

  ThemeMode get themeMode => _themeMode;

  String get languageCode => _languageCode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  Future<void> toggleTheme() =>
      setThemeMode(isDarkMode ? ThemeMode.light : ThemeMode.dark);

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) {
      return;
    }
    _themeMode = mode;
    notifyListeners();
    await _preferences.setString(
      ConstantsManager.themeModePrefsKey,
      mode == ThemeMode.dark ? 'dark' : 'light',
    );
  }

  Future<void> setLanguageCode(String languageCode) async {
    if (_languageCode == languageCode) {
      return;
    }
    _languageCode = languageCode;
    notifyListeners();
    await _preferences.setString(
      ConstantsManager.localeCodePrefsKey,
      languageCode,
    );
  }
}

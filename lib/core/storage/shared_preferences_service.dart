import 'package:shared_preferences/shared_preferences.dart';

import 'app_preferences.dart';

/// Centralized `SharedPreferences` implementation for non-sensitive settings.
class SharedPreferencesService implements AppPreferences {
  SharedPreferencesService(this._preferences);

  final SharedPreferences _preferences;

  static const String _languageKey = 'booknest_language_code';
  static const String _themeModeKey = 'booknest_theme_mode';
  static const String _onboardingKey = 'booknest_onboarding_completed';

  static Future<SharedPreferencesService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return SharedPreferencesService(prefs);
  }

  @override
  Future<String?> getLanguageCode() async {
    final value = _preferences.getString(_languageKey);
    if (value == 'ar' || value == 'en') {
      return value;
    }
    return null;
  }

  @override
  Future<bool> setLanguageCode(String languageCode) {
    return _preferences.setString(_languageKey, languageCode);
  }

  @override
  Future<String?> getThemeMode() async {
    final value = _preferences.getString(_themeModeKey);
    if (value == 'light' || value == 'dark' || value == 'system') {
      return value;
    }
    return null;
  }

  @override
  Future<bool> setThemeMode(String themeMode) {
    return _preferences.setString(_themeModeKey, themeMode);
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    return _preferences.getBool(_onboardingKey) ?? false;
  }

  @override
  Future<bool> setOnboardingCompleted(bool completed) {
    return _preferences.setBool(_onboardingKey, completed);
  }
}

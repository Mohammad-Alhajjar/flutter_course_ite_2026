/// Abstraction for small, non-sensitive local preferences.
///
/// Never store passwords, OTP codes, access tokens, or secrets here.
abstract interface class AppPreferences {
  Future<String?> getLanguageCode();
  Future<bool> setLanguageCode(String languageCode);

  Future<String?> getThemeMode();
  Future<bool> setThemeMode(String themeMode);

  Future<bool> isOnboardingCompleted();
  Future<bool> setOnboardingCompleted(bool completed);
}

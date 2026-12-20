/// Reusable input validation and phone normalization utilities.
abstract final class Validators {
  static const List<String> supportedCountryCodes = <String>[
    '+966',
    '+971',
    '+1',
    '+44',
  ];

  static String normalizePhoneDigits(String raw) {
    return raw.replaceAll(RegExp(r'\D'), '');
  }

  static String formatE164(String countryCode, String rawPhone) {
    return '$countryCode${normalizePhoneDigits(rawPhone)}';
  }

  static bool isValidPhone(String rawPhone) {
    final digits = normalizePhoneDigits(rawPhone);
    return digits.length >= 9 && digits.length <= 12;
  }

  static bool isValidPassword(String password) {
    return password.length >= 8;
  }

  static bool isValidOptionalEmail(String email) {
    final trimmed = email.trim();
    if (trimmed.isEmpty) {
      return true;
    }
    final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return emailPattern.hasMatch(trimmed);
  }
}

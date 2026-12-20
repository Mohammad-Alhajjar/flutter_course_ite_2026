import 'package:flutter_test/flutter_test.dart';
import 'package:lib_manaement_system_app/core/utils/validators.dart';

void main() {
  group('Validators', () {
    test('normalizes phone digits and formats E.164', () {
      expect(Validators.normalizePhoneDigits('50 482 9104'), '504829104');
      expect(Validators.formatE164('+966', '50 482 9104'), '+966504829104');
    });

    test('validates phone numbers', () {
      expect(Validators.isValidPhone('50 482 9104'), isTrue);
      expect(Validators.isValidPhone('12345'), isFalse);
    });

    test('validates passwords', () {
      expect(Validators.isValidPassword('password123'), isTrue);
      expect(Validators.isValidPassword('short'), isFalse);
    });

    test('validates optional email', () {
      expect(Validators.isValidOptionalEmail(''), isTrue);
      expect(Validators.isValidOptionalEmail('student@university.edu'), isTrue);
      expect(Validators.isValidOptionalEmail('not-an-email'), isFalse);
    });
  });
}

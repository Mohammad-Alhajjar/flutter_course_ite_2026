import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lib_manaement_system_app/app/app.dart';
import 'package:lib_manaement_system_app/core/storage/app_preferences.dart';
import 'package:lib_manaement_system_app/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:lib_manaement_system_app/features/books/data/repositories/mock_books_repository.dart';

class _InMemoryPreferences implements AppPreferences {
  String? _language = 'en';
  String? _theme = 'light';
  bool _onboarding = false;

  @override
  Future<String?> getLanguageCode() async => _language;

  @override
  Future<bool> setLanguageCode(String languageCode) async {
    _language = languageCode;
    return true;
  }

  @override
  Future<String?> getThemeMode() async => _theme;

  @override
  Future<bool> setThemeMode(String themeMode) async {
    _theme = themeMode;
    return true;
  }

  @override
  Future<bool> isOnboardingCompleted() async => _onboarding;

  @override
  Future<bool> setOnboardingCompleted(bool completed) async {
    _onboarding = completed;
    return true;
  }
}

void main() {
  testWidgets('BookNest launches splash and transitions to onboarding', (
    tester,
  ) async {
    await tester.pumpWidget(
      BookNestApp(
        preferences: _InMemoryPreferences(),
        authRepository: MockAuthRepository(),
        booksRepository: MockBooksRepository(),
        initialLocale: const Locale('en'),
        initialThemeMode: ThemeMode.light,
        onboardingCompleted: false,
      ),
    );

    expect(find.text('BookNest'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    expect(find.text('Discover thousands of academic books'), findsOneWidget);
  });
}

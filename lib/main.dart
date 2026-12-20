import 'package:flutter/material.dart';

import 'app/app.dart';
import 'core/storage/shared_preferences_service.dart';
import 'features/auth/data/repositories/mock_auth_repository.dart';
import 'features/books/data/repositories/mock_books_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferences = await SharedPreferencesService.create();
  final languageCode = await preferences.getLanguageCode();
  final storedTheme = await preferences.getThemeMode();
  final onboardingCompleted = await preferences.isOnboardingCompleted();

  final initialThemeMode = switch (storedTheme) {
    'dark' => ThemeMode.dark,
    'system' => ThemeMode.system,
    _ => ThemeMode.light,
  };

  runApp(
    BookNestApp(
      preferences: preferences,
      authRepository: MockAuthRepository(),
      booksRepository: MockBooksRepository(),
      initialLocale: Locale(languageCode ?? 'en'),
      initialThemeMode: initialThemeMode,
      onboardingCompleted: onboardingCompleted,
    ),
  );
}

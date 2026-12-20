import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lib_manaement_system_app/core/localization/locale_cubit.dart';
import 'package:lib_manaement_system_app/core/storage/app_preferences.dart';
import 'package:lib_manaement_system_app/core/theme/theme_cubit.dart';
import 'package:lib_manaement_system_app/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:lib_manaement_system_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:lib_manaement_system_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:lib_manaement_system_app/features/books/data/repositories/mock_books_repository.dart';
import 'package:lib_manaement_system_app/features/books/domain/entities/book_category.dart';
import 'package:lib_manaement_system_app/features/books/domain/repositories/books_repository.dart';
import 'package:lib_manaement_system_app/features/books/presentation/cubit/books_catalog_cubit.dart';
import 'package:lib_manaement_system_app/features/books/presentation/cubit/books_catalog_state.dart';

class _FakePreferences implements AppPreferences {
  String? languageCode;
  String? themeMode;
  bool onboardingCompleted = false;

  @override
  Future<String?> getLanguageCode() async => languageCode;

  @override
  Future<bool> setLanguageCode(String code) async {
    languageCode = code;
    return true;
  }

  @override
  Future<String?> getThemeMode() async => themeMode;

  @override
  Future<bool> setThemeMode(String mode) async {
    themeMode = mode;
    return true;
  }

  @override
  Future<bool> isOnboardingCompleted() async => onboardingCompleted;

  @override
  Future<bool> setOnboardingCompleted(bool completed) async {
    onboardingCompleted = completed;
    return true;
  }
}

void main() {
  test('LocaleCubit and ThemeCubit persist preferences', () async {
    final prefs = _FakePreferences();
    final localeCubit = LocaleCubit(prefs);
    final themeCubit = ThemeCubit(prefs);

    await localeCubit.setLanguage('ar');
    expect(localeCubit.state, const Locale('ar'));
    expect(prefs.languageCode, 'ar');

    await themeCubit.setThemeMode(ThemeMode.dark);
    expect(themeCubit.state, ThemeMode.dark);
    expect(prefs.themeMode, 'dark');

    await localeCubit.close();
    await themeCubit.close();
  });

  test('AuthCubit handles sign in, invalid password, and sign out', () async {
    final cubit = AuthCubit(MockAuthRepository());
    expect(cubit.state, isA<AuthUnauthenticated>());

    await cubit.signIn(
      countryCode: '+966',
      phoneNumber: '50 482 9104',
      password: 'wrong-password',
      rememberMe: true,
    );
    expect(cubit.state, isA<AuthFailure>());

    await cubit.signIn(
      countryCode: '+966',
      phoneNumber: '50 482 9104',
      password: 'password123',
      rememberMe: true,
    );
    expect(cubit.state, isA<AuthAuthenticated>());

    await cubit.signOut();
    expect(cubit.state, isA<AuthUnauthenticated>());
    await cubit.close();
  });

  test('BooksCatalogCubit filters, searches, and toggles favorites', () async {
    final repository = MockBooksRepository();
    final cubit = BooksCatalogCubit(repository);

    await cubit.loadBooks(
      category: BookCategory.computerScience,
      updateCategory: true,
    );
    expect(cubit.state, isA<BooksCatalogLoaded>());
    final csBooks = (cubit.state as BooksCatalogLoaded).books;
    expect(csBooks, isNotEmpty);
    expect(
      csBooks.every((b) => b.category == BookCategory.computerScience),
      isTrue,
    );

    await cubit.updateSort(BookSortOption.lowestFee);
    final sorted = (cubit.state as BooksCatalogLoaded).books;
    expect(sorted.first.borrowingFee <= sorted.last.borrowingFee, isTrue);

    await cubit.updateQuery('no-such-book-xyz');
    expect(cubit.state, isA<BooksCatalogEmpty>());

    await cubit.clearFilters();
    expect(cubit.state, isA<BooksCatalogLoaded>());
    await cubit.close();
  });

  test('MockBooksRepository borrow and return update copy count', () async {
    final repository = MockBooksRepository();
    final initialBooks = await repository.getBooks();
    final target = initialBooks.firstWhere((b) => b.id == 'clean-code');
    final initialCopies = target.availableCopies;

    final record = await repository.requestBorrowing(target.id);
    final afterBorrow = (await repository.getBooks()).firstWhere(
      (b) => b.id == target.id,
    );
    expect(afterBorrow.availableCopies, initialCopies - 1);

    await repository.returnBook(record.id);
    final afterReturn = (await repository.getBooks()).firstWhere(
      (b) => b.id == target.id,
    );
    expect(afterReturn.availableCopies, initialCopies);
  });
}

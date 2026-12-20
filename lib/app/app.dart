import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/localization/locale_cubit.dart';
import '../core/storage/app_preferences.dart';
import '../core/theme/theme_cubit.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/presentation/cubit/auth_cubit.dart';
import '../features/books/domain/repositories/books_repository.dart';
import '../features/books/presentation/cubit/books_catalog_cubit.dart';
import '../features/borrowing/presentation/cubit/borrowings_cubit.dart';
import '../features/home/presentation/cubit/home_cubit.dart';
import '../l10n/app_localizations.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

/// Root BookNest widget wiring Bloc providers, localization, theming, and routes.
class BookNestApp extends StatelessWidget {
  const BookNestApp({
    super.key,
    required this.preferences,
    required this.authRepository,
    required this.booksRepository,
    required this.initialLocale,
    required this.initialThemeMode,
    required this.onboardingCompleted,
  });

  final AppPreferences preferences;
  final AuthRepository authRepository;
  final BooksRepository booksRepository;
  final Locale initialLocale;
  final ThemeMode initialThemeMode;
  final bool onboardingCompleted;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => LocaleCubit(preferences, initialLocale: initialLocale),
        ),
        BlocProvider(
          create: (_) => ThemeCubit(preferences, initialMode: initialThemeMode),
        ),
        BlocProvider(create: (_) => AuthCubit(authRepository)),
        BlocProvider(
          create: (_) => HomeCubit(booksRepository)..loadDashboard(),
        ),
        BlocProvider(
          create: (_) => BooksCatalogCubit(booksRepository)..loadBooks(),
        ),
        BlocProvider(
          create: (_) => BorrowingsCubit(booksRepository)..loadBorrowings(),
        ),
      ],
      child: BlocBuilder<LocaleCubit, Locale>(
        builder: (context, locale) {
          return BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                onGenerateTitle: (context) =>
                    AppLocalizations.of(context).appName,
                theme: AppTheme.light(),
                darkTheme: AppTheme.dark(),
                themeMode: themeMode,
                locale: locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                initialRoute: AppRoutes.splash,
                onGenerateRoute: (settings) => AppRoutes.onGenerateRoute(
                  settings,
                  preferences: preferences,
                  onboardingCompleted: onboardingCompleted,
                ),
              );
            },
          );
        },
      ),
    );
  }
}

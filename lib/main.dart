import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_home.dart';
import 'core/constants/constants_manager.dart';
import 'core/localization/localization_manager.dart';
import 'core/theme/theme_manager.dart';
import 'features/books/services/books_service.dart';
import 'features/books/services/firestore_books_service.dart';
import 'features/borrowings/services/borrowings_service.dart';
import 'features/borrowings/services/firestore_borrowings_service.dart';
import 'features/dashboard/services/dashboard_service.dart';
import 'features/dashboard/services/firestore_dashboard_service.dart';
import 'features/members/services/firestore_members_service.dart';
import 'features/members/services/members_service.dart';
import 'features/reports/services/firestore_reports_service.dart';
import 'features/reports/services/reports_service.dart';
import 'features/reservations/services/firestore_reservations_service.dart';
import 'features/reservations/services/reservations_service.dart';
import 'features/settings/providers/app_settings_provider.dart';
import 'firebase_options.dart';
import 'shared/providers/navigation_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Restore theme and language before the first frame to avoid a flash.
  final SharedPreferences preferences = await SharedPreferences.getInstance();
  final AppSettingsProvider settings = AppSettingsProvider(preferences);

  runApp(
    EasyLocalization(
      supportedLocales: LocalizationManager.supportedLocales,
      path: LocalizationManager.translationsPath,
      fallbackLocale: LocalizationManager.fallbackLocale,
      startLocale: LocalizationManager.resolveLocale(settings.languageCode),
      saveLocale: false,
      useFallbackTranslations: true,
      child: BookNestApp(settings: settings),
    ),
  );
}

class BookNestApp extends StatelessWidget {
  const BookNestApp({super.key, required this.settings, this.dashboardService});

  final AppSettingsProvider settings;

  /// Optional dashboard service override, used by tests.
  final DashboardService? dashboardService;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AppSettingsProvider>.value(value: settings),
        ChangeNotifierProvider<NavigationProvider>(
          create: (_) => NavigationProvider(),
        ),
        Provider<DashboardService>(
          create: (_) =>
              dashboardService ??
              FirestoreDashboardService(FirebaseFirestore.instance),
        ),
        Provider<BooksService>(
          create: (_) => FirestoreBooksService(FirebaseFirestore.instance),
        ),
        Provider<MembersService>(
          create: (_) => FirestoreMembersService(FirebaseFirestore.instance),
        ),
        Provider<BorrowingsService>(
          create: (_) => FirestoreBorrowingsService(FirebaseFirestore.instance),
        ),
        Provider<ReservationsService>(
          create: (_) =>
              FirestoreReservationsService(FirebaseFirestore.instance),
        ),
        Provider<ReportsService>(
          create: (_) => FirestoreReportsService(FirebaseFirestore.instance),
        ),
      ],
      child: Consumer<AppSettingsProvider>(
        builder: (BuildContext context, AppSettingsProvider settings, _) {
          return MaterialApp(
            title: ConstantsManager.appName,
            debugShowCheckedModeBanner: false,
            theme: ThemeManager.lightTheme,
            darkTheme: ThemeManager.darkTheme,
            themeMode: settings.themeMode,
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: const AppHome(),
          );
        },
      ),
    );
  }
}

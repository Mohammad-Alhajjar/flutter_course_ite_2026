import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_session/core/localization/localization_manager.dart';
import 'package:firebase_session/features/dashboard/models/activity_item.dart';
import 'package:firebase_session/features/dashboard/models/category_share.dart';
import 'package:firebase_session/features/dashboard/models/dashboard_date_range.dart';
import 'package:firebase_session/features/dashboard/models/dashboard_notification.dart';
import 'package:firebase_session/features/dashboard/models/dashboard_snapshot.dart';
import 'package:firebase_session/features/dashboard/models/due_loan.dart';
import 'package:firebase_session/features/dashboard/models/monthly_stat.dart';
import 'package:firebase_session/features/dashboard/models/popular_book.dart';
import 'package:firebase_session/features/dashboard/services/dashboard_service.dart';
import 'package:firebase_session/features/settings/providers/app_settings_provider.dart';
import 'package:firebase_session/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeDashboardService implements DashboardService {
  _FakeDashboardService(this.snapshot);

  final DashboardSnapshot snapshot;

  @override
  Future<DashboardSnapshot> getDashboardSnapshot({
    required DashboardRangePreset rangePreset,
  }) async => snapshot;
}

DashboardSnapshot _buildSnapshot() {
  return DashboardSnapshot(
    totalTitles: 1420,
    totalCopies: 48920,
    availableCopies: 45362,
    totalMembers: 12480,
    activeMembers: 12194,
    pendingRequests: 18,
    activeBorrowings: 3412,
    overdueBorrowings: 146,
    revenueInRange: 14820,
    monthlyBorrowings: <MonthlyStat>[
      MonthlyStat(month: DateTime(2026, 7), value: 2100),
      MonthlyStat(month: DateTime(2026, 8), value: 2500),
      MonthlyStat(month: DateTime(2026, 9), value: 3100),
      MonthlyStat(month: DateTime(2026, 10), value: 2950),
      MonthlyStat(month: DateTime(2026, 11), value: 3300),
      MonthlyStat(month: DateTime(2026, 12), value: 3690),
    ],
    monthlyRevenue: <MonthlyStat>[
      MonthlyStat(month: DateTime(2026, 7), value: 1900),
      MonthlyStat(month: DateTime(2026, 8), value: 2300),
      MonthlyStat(month: DateTime(2026, 9), value: 2900),
      MonthlyStat(month: DateTime(2026, 10), value: 2700),
      MonthlyStat(month: DateTime(2026, 11), value: 2400),
      MonthlyStat(month: DateTime(2026, 12), value: 2620),
    ],
    categoryShares: const <CategoryShare>[
      CategoryShare(name: 'Computer Science', bookCount: 35),
      CategoryShare(name: 'Sciences', bookCount: 27),
      CategoryShare(name: 'Economics', bookCount: 21),
      CategoryShare(name: 'Literature', bookCount: 17),
    ],
    recentActivity: <ActivityItem>[
      ActivityItem(
        id: 'BRW-1',
        memberName: 'Layla Hassan',
        bookTitle: 'Introduction to Algorithms',
        status: BorrowingStatus.active,
        date: DateTime(2026, 12, 22),
      ),
      ActivityItem(
        id: 'BRW-2',
        memberName: 'Omar Al-Farooq',
        bookTitle: 'Clean Architecture',
        status: BorrowingStatus.returned,
        date: DateTime(2026, 12, 22),
      ),
    ],
    upcomingDue: <DueLoan>[
      DueLoan(
        id: 'BRW-3',
        bookTitle: 'Linear Algebra & Applications',
        memberName: 'Omar Al-Farooq',
        dueDate: DateTime(2026, 12, 23),
      ),
    ],
    popularBooks: const <PopularBook>[
      PopularBook(
        id: 'book-1',
        title: 'Introduction to Algorithms',
        loanCount: 312,
      ),
    ],
    notifications: const <DashboardNotification>[
      DashboardNotification(topic: NotificationTopic.overdue, count: 146),
      DashboardNotification(topic: NotificationTopic.addedBooks, count: 42),
    ],
    chartRangeStart: DateTime(2026, 7),
    chartRangeEnd: DateTime(2026, 12),
  );
}

Future<void> _pumpDashboard(
  WidgetTester tester, {
  Locale locale = const Locale('en', 'US'),
}) async {
  tester.view.physicalSize = const Size(1600, 1400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues(<String, Object>{
    'booknest_theme_mode': 'light',
    'booknest_locale_code': locale.languageCode,
  });
  final SharedPreferences preferences = await SharedPreferences.getInstance();
  final AppSettingsProvider settings = AppSettingsProvider(preferences);

  await EasyLocalization.ensureInitialized();
  await tester.pumpWidget(
    EasyLocalization(
      // A unique key gives each test a fresh localization state.
      key: ValueKey<String>(locale.languageCode),
      supportedLocales: LocalizationManager.supportedLocales,
      path: LocalizationManager.translationsPath,
      fallbackLocale: LocalizationManager.fallbackLocale,
      startLocale: locale,
      saveLocale: false,
      useFallbackTranslations: true,
      child: BookNestApp(
        settings: settings,
        dashboardService: _FakeDashboardService(_buildSnapshot()),
      ),
    ),
  );
  // Translation files load from real async I/O. Let the loader finish before
  // settling the widget tree.
  for (int i = 0; i < 20 && find.byType(Scaffold).evaluate().isEmpty; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 25)),
    );
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Dashboard shows KPIs, charts and activity in English', (
    WidgetTester tester,
  ) async {
    await _pumpDashboard(tester);

    expect(find.text('Dashboard'), findsWidgets);
    expect(find.text('48,920'), findsOneWidget);
    expect(find.text('45,362'), findsOneWidget);
    expect(find.text(r'$14,820'), findsOneWidget);
    expect(find.text('146'), findsOneWidget);
    expect(find.text('Recent Activity'), findsOneWidget);
    expect(find.text('Layla Hassan'), findsOneWidget);
    expect(find.text('Upcoming Due Dates'), findsOneWidget);
    expect(find.text('Most Borrowed Books'), findsOneWidget);
    expect(find.text('Recent Notifications'), findsOneWidget);

    // Switch to Arabic with the header language button.
    await tester.tap(find.text('EN'));
    for (int i = 0; i < 20 && find.text('EN').evaluate().isNotEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 25)),
      );
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(find.text('لوحة التحكم'), findsWidgets);
    expect(find.text('إجمالي الكتب'), findsOneWidget);
    expect(find.text('النشاط الأخير'), findsOneWidget);
  });
}

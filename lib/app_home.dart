import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'features/books/pages/books_page.dart';
import 'features/borrowings/pages/borrowings_page.dart';
import 'features/dashboard/pages/dashboard_page.dart';
import 'features/members/pages/members_page.dart';
import 'features/reports/pages/reports_page.dart';
import 'features/reservations/pages/reservations_page.dart';
import 'shared/models/app_section.dart';
import 'shared/providers/navigation_provider.dart';

/// Shows the page for the section selected in the sidebar.
class AppHome extends StatelessWidget {
  const AppHome({super.key});

  @override
  Widget build(BuildContext context) {
    final AppSection section = context
        .watch<NavigationProvider>()
        .currentSection;
    return switch (section) {
      AppSection.dashboard => const DashboardPage(),
      AppSection.books => const BooksPage(),
      AppSection.members => const MembersPage(),
      AppSection.borrowings => const BorrowingsPage(),
      AppSection.reservations => const ReservationsPage(),
      AppSection.reports => const ReportsPage(),
    };
  }
}

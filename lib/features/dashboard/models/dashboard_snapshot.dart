import 'activity_item.dart';
import 'category_share.dart';
import 'dashboard_notification.dart';
import 'due_loan.dart';
import 'monthly_stat.dart';
import 'popular_book.dart';

/// Complete read model for the dashboard page.
class DashboardSnapshot {
  const DashboardSnapshot({
    required this.totalTitles,
    required this.totalCopies,
    required this.availableCopies,
    required this.totalMembers,
    required this.activeMembers,
    required this.pendingRequests,
    required this.activeBorrowings,
    required this.overdueBorrowings,
    required this.revenueInRange,
    required this.monthlyBorrowings,
    required this.monthlyRevenue,
    required this.categoryShares,
    required this.recentActivity,
    required this.upcomingDue,
    required this.popularBooks,
    required this.notifications,
    required this.chartRangeStart,
    required this.chartRangeEnd,
  });

  /// Number of book documents (titles).
  final int totalTitles;

  /// Sum of `totalCopies` across all books.
  final int totalCopies;

  /// Sum of `availableCopies` across all books.
  final int availableCopies;

  final int totalMembers;
  final int activeMembers;

  /// Borrowing requests waiting for approval.
  final int pendingRequests;

  /// Current loans with status `active`.
  final int activeBorrowings;

  /// Current loans with status `overdue`.
  final int overdueBorrowings;

  /// Fees and late penalties collected inside the selected date range.
  final double revenueInRange;

  /// Borrowings per month for the trailing chart months.
  final List<MonthlyStat> monthlyBorrowings;

  /// Revenue per month for the trailing chart months.
  final List<MonthlyStat> monthlyRevenue;

  /// Book titles per category (top categories plus an optional "Other").
  final List<CategoryShare> categoryShares;

  /// Latest borrowing events inside the selected date range.
  final List<ActivityItem> recentActivity;

  /// Active loans due inside the upcoming window.
  final List<DueLoan> upcomingDue;

  /// Books ranked by borrow count.
  final List<PopularBook> popularBooks;

  final List<DashboardNotification> notifications;

  /// First month shown in the charts.
  final DateTime chartRangeStart;

  /// Last month shown in the charts.
  final DateTime chartRangeEnd;

  /// Overdue loans as a percentage of all open loans.
  double get overdueRatePercent {
    final int openLoans = activeBorrowings + overdueBorrowings;
    if (openLoans <= 0) {
      return 0;
    }
    return overdueBorrowings / openLoans * 100;
  }

  /// Available copies as a percentage of all copies.
  double get availabilityPercent {
    if (totalCopies <= 0) {
      return 0;
    }
    return availableCopies / totalCopies * 100;
  }

  /// Total titles counted in the category donut.
  int get categoryTitleTotal => categoryShares.fold<int>(
    0,
    (int sum, CategoryShare item) => sum + item.bookCount,
  );

  /// Average borrowings per month over the chart months.
  double get averageMonthlyBorrowings {
    if (monthlyBorrowings.isEmpty) {
      return 0;
    }
    final double total = monthlyBorrowings.fold<double>(
      0,
      (double sum, MonthlyStat item) => sum + item.value,
    );
    return total / monthlyBorrowings.length;
  }

  /// True when the library has no data at all.
  bool get isEmpty =>
      totalTitles == 0 &&
      totalMembers == 0 &&
      pendingRequests == 0 &&
      activeBorrowings == 0 &&
      overdueBorrowings == 0;
}

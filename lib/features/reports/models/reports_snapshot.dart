/// One month of the "Borrowings vs. Returns" chart.
class ReportMonthStat {
  const ReportMonthStat({
    required this.month,
    required this.borrowed,
    required this.returned,
  });

  final DateTime month;
  final int borrowed;
  final int returned;
}

/// A book ranked by loan count in the reports page.
class ReportPopularBook {
  const ReportPopularBook({required this.title, required this.loanCount});

  final String title;
  final int loanCount;
}

/// Read model for the reports page.
class ReportsSnapshot {
  const ReportsSnapshot({
    required this.totalBorrowings,
    required this.totalReturns,
    required this.averageDurationDays,
    required this.overdueRatePercent,
    required this.totalRevenue,
    required this.activeMembers,
    required this.monthly,
    required this.popularBooks,
    required this.availableCategories,
    required this.rangeStart,
    required this.rangeEnd,
  });

  final int totalBorrowings;
  final int totalReturns;
  final double averageDurationDays;
  final double overdueRatePercent;
  final double totalRevenue;
  final int activeMembers;
  final List<ReportMonthStat> monthly;
  final List<ReportPopularBook> popularBooks;
  final List<String> availableCategories;
  final DateTime rangeStart;
  final DateTime rangeEnd;
}

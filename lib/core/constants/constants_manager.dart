/// App-wide constants that are not user-facing text.
class ConstantsManager {
  const ConstantsManager._();

  static const String appName = 'BookNest Admin';

  // Firestore collection names.
  static const String booksCollection = 'books';
  static const String categoriesCollection = 'categories';
  static const String membersCollection = 'members';
  static const String borrowingsCollection = 'borrowings';
  static const String reservationsCollection = 'reservations';
  static const String paymentsCollection = 'payments';

  // Firestore document status values.
  static const String memberStatusActive = 'active';
  static const String memberStatusSuspended = 'suspended';
  static const String borrowingStatusPending = 'pending';
  static const String borrowingStatusActive = 'active';
  static const String borrowingStatusReturned = 'returned';
  static const String borrowingStatusOverdue = 'overdue';
  static const String reservationStatusPending = 'pending';
  static const String reservationStatusReady = 'ready';
  static const String reservationStatusCompleted = 'completed';
  static const String reservationStatusCancelled = 'cancelled';
  static const String paymentStatusPaid = 'paid';
  static const String paymentStatusPending = 'pending';
  static const String paymentStatusFailed = 'failed';
  static const String paymentTypeBorrowingFee = 'borrowing_fee';
  static const String paymentTypeLatePenalty = 'late_penalty';
  static const String paymentTypeOther = 'other';

  // Local preferences keys (SharedPreferences, non-sensitive only).
  static const String themeModePrefsKey = 'booknest_theme_mode';
  static const String localeCodePrefsKey = 'booknest_locale_code';

  // Pagination defaults.
  static const int defaultPageSize = 10;
  static const List<int> pageSizeOptions = <int>[10, 25, 50];

  // Collection read limits. Pages use these instead of loading everything.
  static const int booksScanLimit = 300;
  static const int membersScanLimit = 300;
  static const int borrowingsScanLimit = 400;
  static const int reservationsScanLimit = 200;
  static const int paymentsScanLimit = 200;
  static const int reportsBooksLimit = 500;

  // Borrowing rules.
  static const int loanPeriodDays = 14;
  static const double latePenaltyPerDay = 1.0;

  // Dashboard query limits.
  static const int dashboardActivityLimit = 5;
  static const int dashboardPopularLimit = 3;
  static const int dashboardDueLimit = 3;
  static const int dashboardUpcomingWindowHours = 48;
  static const int dashboardChartMonths = 6;
  static const int dashboardRecentBooksDays = 7;
  static const int dashboardCategoryLimit = 20;
  static const int dashboardTopCategoryCount = 4;
  static const int dashboardBooksScanLimit = 500;

  // Reports.
  static const int reportsTopBooksLimit = 4;
  static const int reportsChartMonths = 6;

  // Layout: spacing scale on a 4px grid.
  static const double spaceXs = 4;
  static const double spaceSm = 8;
  static const double spaceMd = 12;
  static const double spaceLg = 16;
  static const double spaceXl = 20;
  static const double space2xl = 24;
  static const double space3xl = 32;

  // Layout: shell dimensions.
  static const double sidebarExpandedWidth = 250;
  static const double sidebarCollapsedWidth = 76;
  static const double headerHeight = 72;

  // Layout: responsive breakpoints.
  static const double compactBreakpoint = 640;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1024;
  static const double wideBreakpoint = 1280;
}

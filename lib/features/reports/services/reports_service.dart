import '../models/reports_snapshot.dart';

/// Data source for the reports page.
abstract interface class ReportsService {
  /// Builds the report data for a date range and optional book category.
  /// Throws [AppException] on failure.
  Future<ReportsSnapshot> getReports({
    required DateTime start,
    required DateTime end,
    String? category,
  });
}

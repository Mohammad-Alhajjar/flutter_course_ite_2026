import '../models/dashboard_date_range.dart';
import '../models/dashboard_snapshot.dart';

/// Data source for the dashboard page.
abstract interface class DashboardService {
  /// Reads and aggregates all data needed by the dashboard.
  ///
  /// Throws [AppException] on failure.
  Future<DashboardSnapshot> getDashboardSnapshot({
    required DashboardRangePreset rangePreset,
  });
}

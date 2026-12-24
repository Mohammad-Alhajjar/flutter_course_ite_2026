/// Date range presets offered on the dashboard header.
enum DashboardRangePreset { last30Days, fallSemester, academicYear }

/// Resolved date range with inclusive [start] and [end].
class DashboardDateRange {
  const DashboardDateRange({required this.start, required this.end});

  final DateTime start;
  final DateTime end;

  /// Resolves a preset against the current time.
  static DashboardDateRange resolve(DashboardRangePreset preset, DateTime now) {
    final DateTime endOfToday = DateTime(
      now.year,
      now.month,
      now.day,
      23,
      59,
      59,
      999,
    );
    switch (preset) {
      case DashboardRangePreset.last30Days:
        final DateTime startOfToday = DateTime(now.year, now.month, now.day);
        return DashboardDateRange(
          start: startOfToday.subtract(const Duration(days: 29)),
          end: endOfToday,
        );
      case DashboardRangePreset.fallSemester:
        return DashboardDateRange(
          start: DateTime(now.year, 9, 1),
          end: DateTime(now.year, 12, 31, 23, 59, 59, 999),
        );
      case DashboardRangePreset.academicYear:
        return DashboardDateRange(
          start: DateTime(now.year, 1, 1),
          end: DateTime(now.year, 12, 31, 23, 59, 59, 999),
        );
    }
  }

  /// First day of the month that contains [date].
  static DateTime monthStart(DateTime date) => DateTime(date.year, date.month);

  /// First day of the month after the one that contains [date].
  static DateTime nextMonthStart(DateTime date) =>
      DateTime(date.year, date.month + 1);

  /// The last [count] months, oldest first, each set to its first day.
  static List<DateTime> trailingMonths(DateTime now, int count) => <DateTime>[
    for (int i = count - 1; i >= 0; i--) DateTime(now.year, now.month - i),
  ];
}

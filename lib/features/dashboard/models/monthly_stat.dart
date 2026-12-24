/// One point in a monthly chart series.
class MonthlyStat {
  const MonthlyStat({required this.month, required this.value});

  /// First day of the month.
  final DateTime month;

  final double value;
}

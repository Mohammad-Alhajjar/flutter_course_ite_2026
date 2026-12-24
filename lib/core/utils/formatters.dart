import 'package:easy_localization/easy_localization.dart';

import '../strings/strings_manager.dart';

/// Formatting helpers for numbers, money and dates.
///
/// The app avoids extra formatting packages, so grouping and compact numbers
/// are implemented here with tabular Latin digits (readable in LTR and RTL).
class Formatters {
  const Formatters._();

  /// Groups integer digits with commas: 48920 -> "48,920".
  static String integer(num value) {
    final int rounded = value.round();
    final String digits = rounded.abs().toString();
    final StringBuffer buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(digits[i]);
    }
    return rounded < 0 ? '-$buffer' : buffer.toString();
  }

  /// Compact form for axes and chart centers: 48920 -> "48.9k".
  static String compact(num value) {
    final num absolute = value.abs();
    if (absolute >= 1000000000) {
      return '${_trimDecimal(value / 1000000000)}B';
    }
    if (absolute >= 1000000) {
      return '${_trimDecimal(value / 1000000)}M';
    }
    if (absolute >= 1000) {
      return '${_trimDecimal(value / 1000)}k';
    }
    if (value == value.roundToDouble()) {
      return integer(value);
    }
    return _trimDecimal(value.toDouble());
  }

  /// Money with a dollar sign. Whole amounts drop the cents.
  static String currency(num value) {
    final num absolute = value.abs();
    final String sign = value < 0 ? '-' : '';
    final int whole = absolute.floor();
    final int cents = ((absolute - whole) * 100).round();
    if (cents == 0) {
      return '$sign\$${integer(whole)}';
    }
    final String centsText = cents < 10 ? '0$cents' : '$cents';
    return '$sign\$${integer(whole)}.$centsText';
  }

  /// One decimal place, without the percent sign: "4.2".
  static String percent(double value) {
    if (!value.isFinite) {
      return '0.0';
    }
    return value.toStringAsFixed(1);
  }

  /// Short month name in the active language: "Dec" or "ديسمبر".
  static String monthShort(DateTime date) =>
      StringsManager.monthKeys[date.month - 1].tr();

  /// Full date: "Dec 22, 2026".
  static String date(DateTime date) =>
      '${monthShort(date)} ${date.day}, ${date.year}';

  /// Day and month only: "Dec 23".
  static String shortDate(DateTime date) => '${monthShort(date)} ${date.day}';

  /// Date and 24-hour time: "Dec 22, 09:14".
  static String dateTime(DateTime date) {
    final String hour = date.hour.toString().padLeft(2, '0');
    final String minute = date.minute.toString().padLeft(2, '0');
    return '${shortDate(date)}, $hour:$minute';
  }

  /// Month range label: "Jul – Dec 2026".
  static String monthRange(DateTime start, DateTime end) {
    if (start.year == end.year) {
      return '${monthShort(start)} – ${monthShort(end)} ${end.year}';
    }
    return '${monthShort(start)} ${start.year} – '
        '${monthShort(end)} ${end.year}';
  }

  /// Short month range without the year: "Nov 22 – Dec 22".
  static String dayRange(DateTime start, DateTime end) =>
      '${shortDate(start)} – ${shortDate(end)}';

  static String _trimDecimal(num value) {
    final String text = value.toStringAsFixed(1);
    return text.endsWith('.0') ? text.substring(0, text.length - 2) : text;
  }
}

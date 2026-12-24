import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/models/borrowing_status.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/status_badge.dart';

/// Translated label for a borrowing status.
String borrowingStatusLabel(BorrowingStatus status) => switch (status) {
  BorrowingStatus.pending => StringsManager.statusPending.tr(),
  BorrowingStatus.active => StringsManager.statusActive.tr(),
  BorrowingStatus.returned => StringsManager.statusCompleted.tr(),
  BorrowingStatus.overdue => StringsManager.statusOverdue.tr(),
};

/// Badge tone for a borrowing status.
StatusTone borrowingStatusTone(BorrowingStatus status) => switch (status) {
  BorrowingStatus.pending => StatusTone.warning,
  BorrowingStatus.active => StatusTone.info,
  BorrowingStatus.returned => StatusTone.success,
  BorrowingStatus.overdue => StatusTone.error,
};

/// Due date with a relative note, for example "Jan 05, 2027 (14d)".
String borrowingDueSummary(DateTime? dueDate, BorrowingStatus status) {
  if (dueDate == null) {
    return StringsManager.commonNotAvailable.tr();
  }
  final String date = Formatters.date(dueDate);
  final int days = DateUtils.dateOnly(
    dueDate,
  ).difference(DateUtils.dateOnly(DateTime.now())).inDays;

  switch (status) {
    case BorrowingStatus.pending:
      final int wait = days < 0 ? 0 : days;
      return '$date (${StringsManager.borrowingsDueInDays.tr(namedArgs: <String, String>{'count': '$wait'})})';
    case BorrowingStatus.active:
      if (days < 0) {
        return '$date (${StringsManager.borrowingsDaysOverdue.tr(namedArgs: <String, String>{'count': '${-days}'})})';
      }
      if (days == 0) {
        return '$date (${StringsManager.borrowingsDueToday.tr()})';
      }
      return '$date (${StringsManager.borrowingsDaysLeft.tr(namedArgs: <String, String>{'count': '$days'})})';
    case BorrowingStatus.overdue:
      final int late = days < 0 ? -days : 0;
      return '$date (${StringsManager.borrowingsDaysOverdue.tr(namedArgs: <String, String>{'count': '$late'})})';
    case BorrowingStatus.returned:
      return date;
  }
}

/// Color for the due date text: red when late, amber when due soon.
Color borrowingDueColor(
  ThemeData theme,
  DateTime? dueDate,
  BorrowingStatus status,
) {
  final ColorScheme scheme = theme.colorScheme;
  if (status == BorrowingStatus.returned || status == BorrowingStatus.pending) {
    return scheme.onSurfaceVariant;
  }
  if (dueDate == null) {
    return scheme.onSurfaceVariant;
  }
  final int days = DateUtils.dateOnly(
    dueDate,
  ).difference(DateUtils.dateOnly(DateTime.now())).inDays;
  if (status == BorrowingStatus.overdue || days < 0) {
    return ColorsManager.errorText(scheme);
  }
  if (days <= 2) {
    return ColorsManager.warningText(scheme);
  }
  return scheme.onSurfaceVariant;
}

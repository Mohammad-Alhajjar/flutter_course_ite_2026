import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/text_styles.dart';
import '../../../shared/widgets/section_card.dart';
import '../../../shared/widgets/state_views.dart';
import '../../../shared/widgets/status_badge.dart';
import '../../../shared/widgets/table_scroll.dart';
import '../models/reports_snapshot.dart';
import '../providers/reports_provider.dart';

/// Table of generated reports with preview and CSV actions.
class GeneratedReportsTable extends StatelessWidget {
  const GeneratedReportsTable({
    super.key,
    required this.reports,
    required this.periodLabel,
    required this.onView,
    required this.onCsv,
  });

  final List<GeneratedReportKind> reports;
  final String periodLabel;
  final ValueChanged<GeneratedReportKind> onView;
  final ValueChanged<GeneratedReportKind> onCsv;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final TextStyle? headerStyle = theme.textTheme.labelSmall?.copyWith(
      color: scheme.onSurfaceVariant,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
    );
    final String today = Formatters.date(DateTime.now());

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(ConstantsManager.spaceXl),
            child: Text(
              StringsManager.reportsGeneratedTitle.tr(),
              style: theme.textTheme.titleLarge,
            ),
          ),
          Divider(height: 1, color: scheme.outlineVariant),
          if (reports.isEmpty)
            EmptyStateMessage(
              message: StringsManager.reportsEmpty.tr(),
              icon: Icons.summarize_outlined,
            )
          else
            TableScroll(
              minWidth: 880,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    color: scheme.surfaceContainerLow,
                    padding: const EdgeInsets.symmetric(
                      horizontal: ConstantsManager.spaceLg,
                      vertical: ConstantsManager.spaceMd,
                    ),
                    child: Row(
                      children: <Widget>[
                        _header(
                          3,
                          StringsManager.reportsColumnName.tr(),
                          headerStyle,
                        ),
                        _header(
                          2,
                          StringsManager.reportsColumnCategory.tr(),
                          headerStyle,
                        ),
                        _header(
                          2,
                          StringsManager.reportsColumnDate.tr(),
                          headerStyle,
                        ),
                        _header(
                          2,
                          StringsManager.reportsColumnPeriod.tr(),
                          headerStyle,
                        ),
                        _header(
                          2,
                          StringsManager.reportsColumnStatus.tr(),
                          headerStyle,
                        ),
                        _header(
                          3,
                          StringsManager.reportsColumnActions.tr(),
                          headerStyle,
                          alignEnd: true,
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 1, color: scheme.outlineVariant),
                  for (int i = 0; i < reports.length; i++) ...<Widget>[
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: ConstantsManager.spaceLg,
                        vertical: ConstantsManager.spaceMd,
                      ),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            flex: 3,
                            child: Padding(
                              padding: const EdgeInsetsDirectional.only(
                                end: ConstantsManager.spaceMd,
                              ),
                              child: Text(
                                generatedReportName(reports[i]),
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsetsDirectional.only(
                                end: ConstantsManager.spaceMd,
                              ),
                              child: Text(
                                generatedReportCategory(reports[i]),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsetsDirectional.only(
                                end: ConstantsManager.spaceMd,
                              ),
                              child: Text(
                                today,
                                style: theme.textTheme.bodySmall
                                    ?.copyWith(color: scheme.onSurfaceVariant)
                                    .tabular,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsetsDirectional.only(
                                end: ConstantsManager.spaceMd,
                              ),
                              child: Text(
                                periodLabel,
                                style: theme.textTheme.bodySmall
                                    ?.copyWith(color: scheme.onSurface)
                                    .tabular,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsetsDirectional.only(
                                end: ConstantsManager.spaceMd,
                              ),
                              child: Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: StatusBadge(
                                  label: StringsManager.reportsStatusReady.tr(),
                                  tone: StatusTone.success,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: Wrap(
                                spacing: ConstantsManager.spaceSm,
                                runSpacing: ConstantsManager.spaceXs,
                                alignment: WrapAlignment.end,
                                children: <Widget>[
                                  OutlinedButton(
                                    onPressed: () => onView(reports[i]),
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      minimumSize: const Size(0, 30),
                                    ),
                                    child: Text(
                                      StringsManager.reportsActionView.tr(),
                                    ),
                                  ),
                                  OutlinedButton(
                                    onPressed: () => onCsv(reports[i]),
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      minimumSize: const Size(0, 30),
                                    ),
                                    child: Text(
                                      StringsManager.reportsActionCsv.tr(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (i < reports.length - 1)
                      Divider(height: 1, color: scheme.outlineVariant),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _header(
    int flex,
    String label,
    TextStyle? style, {
    bool alignEnd = false,
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(
          end: ConstantsManager.spaceMd,
        ),
        child: Text(
          label.toUpperCase(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: alignEnd ? TextAlign.end : TextAlign.start,
          style: style,
        ),
      ),
    );
  }
}

/// Translated report name.
String generatedReportName(GeneratedReportKind kind) => switch (kind) {
  GeneratedReportKind.circulationAudit =>
    StringsManager.reportsNameCirculation.tr(),
  GeneratedReportKind.revenueLedger => StringsManager.reportsNameRevenue.tr(),
  GeneratedReportKind.overdueReport => StringsManager.reportsNameOverdue.tr(),
  GeneratedReportKind.membersSummary => StringsManager.reportsNameMembers.tr(),
};

/// Translated report category.
String generatedReportCategory(GeneratedReportKind kind) => switch (kind) {
  GeneratedReportKind.circulationAudit || GeneratedReportKind.overdueReport =>
    StringsManager.reportsCategoryCirculation.tr(),
  GeneratedReportKind.revenueLedger =>
    StringsManager.reportsCategoryFinancial.tr(),
  GeneratedReportKind.membersSummary =>
    StringsManager.reportsCategoryMembers.tr(),
};

/// Label/value rows used by the preview dialog and CSV export.
List<MapEntry<String, String>> reportEntries(
  GeneratedReportKind kind,
  ReportsSnapshot snapshot,
) {
  final String borrowings = Formatters.integer(snapshot.totalBorrowings);
  final String returns = Formatters.integer(snapshot.totalReturns);
  final String duration = StringsManager.reportsKpiAvgDays.tr(
    namedArgs: <String, String>{
      'value': snapshot.averageDurationDays.toStringAsFixed(1),
    },
  );
  final String overdueRate =
      '${Formatters.percent(snapshot.overdueRatePercent)}%';
  final String revenue = Formatters.currency(snapshot.totalRevenue);
  final String activeMembers = Formatters.integer(snapshot.activeMembers);

  switch (kind) {
    case GeneratedReportKind.circulationAudit:
      return <MapEntry<String, String>>[
        MapEntry<String, String>(
          StringsManager.reportsKpiTotalBorrowings.tr(),
          borrowings,
        ),
        MapEntry<String, String>(
          StringsManager.reportsKpiTotalReturns.tr(),
          returns,
        ),
        MapEntry<String, String>(
          StringsManager.reportsKpiAvgDuration.tr(),
          duration,
        ),
        MapEntry<String, String>(
          StringsManager.reportsKpiOverdueRate.tr(),
          overdueRate,
        ),
      ];
    case GeneratedReportKind.revenueLedger:
      return <MapEntry<String, String>>[
        MapEntry<String, String>(
          StringsManager.reportsKpiTotalRevenue.tr(),
          revenue,
        ),
        MapEntry<String, String>(
          StringsManager.reportsKpiTotalReturns.tr(),
          returns,
        ),
        MapEntry<String, String>(
          StringsManager.reportsKpiAvgDuration.tr(),
          duration,
        ),
      ];
    case GeneratedReportKind.overdueReport:
      return <MapEntry<String, String>>[
        MapEntry<String, String>(
          StringsManager.reportsKpiOverdueRate.tr(),
          overdueRate,
        ),
        MapEntry<String, String>(
          StringsManager.reportsKpiTotalBorrowings.tr(),
          borrowings,
        ),
      ];
    case GeneratedReportKind.membersSummary:
      return <MapEntry<String, String>>[
        MapEntry<String, String>(
          StringsManager.reportsKpiActiveMembers.tr(),
          activeMembers,
        ),
        MapEntry<String, String>(
          StringsManager.reportsKpiTotalBorrowings.tr(),
          borrowings,
        ),
        MapEntry<String, String>(
          StringsManager.reportsKpiTotalReturns.tr(),
          returns,
        ),
      ];
  }
}

/// Preview dialog for one generated report.
class ReportPreviewDialog extends StatelessWidget {
  const ReportPreviewDialog({
    super.key,
    required this.kind,
    required this.snapshot,
    required this.periodLabel,
  });

  final GeneratedReportKind kind;
  final ReportsSnapshot snapshot;
  final String periodLabel;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final List<MapEntry<String, String>> rows = reportEntries(kind, snapshot);

    return AlertDialog(
      title: Text(generatedReportName(kind)),
      content: SizedBox(
        width: 400,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                StringsManager.reportsColumnPeriod.tr(),
                style: theme.textTheme.labelMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 2),
              Text(periodLabel, style: theme.textTheme.bodyMedium?.tabular),
              const SizedBox(height: ConstantsManager.spaceMd),
              Divider(height: 1, color: scheme.outlineVariant),
              for (final MapEntry<String, String> row in rows)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          row.key,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      const SizedBox(width: ConstantsManager.spaceMd),
                      Text(
                        row.value,
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w600)
                            .tabular,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: <Widget>[
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(StringsManager.commonClose.tr()),
        ),
      ],
    );
  }
}

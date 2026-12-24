import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:provider/provider.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/models/app_section.dart';
import '../../../shared/widgets/app_shell.dart';
import '../../../shared/widgets/page_container.dart';
import '../../../shared/widgets/page_heading.dart';
import '../../../shared/widgets/state_views.dart';
import '../../../shared/widgets/stat_grid.dart';
import '../../../shared/widgets/stat_tile.dart';
import '../models/reports_snapshot.dart';
import '../providers/reports_provider.dart';
import '../services/reports_service.dart';
import '../widgets/generated_reports_table.dart';
import '../widgets/reports_charts_section.dart';
import '../widgets/reports_filter_bar.dart';

/// Reports and analytics page (View).
class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ReportsProvider>(
      create: (BuildContext context) =>
          ReportsProvider(context.read<ReportsService>())..load(),
      child: const _ReportsView(),
    );
  }
}

class _ReportsView extends StatelessWidget {
  const _ReportsView();

  @override
  Widget build(BuildContext context) {
    final ReportsProvider provider = context.watch<ReportsProvider>();

    final Widget body;
    if (!provider.hasLoaded && provider.isLoading) {
      body = LoadingView(message: StringsManager.statesLoadingGeneric.tr());
    } else if (!provider.hasLoaded && provider.error != null) {
      body = ErrorStateView(
        message: provider.error!.messageKey.tr(),
        onRetry: provider.retry,
      );
    } else {
      body = _ReportsContent(provider: provider);
    }

    return AppShell(
      activeSection: AppSection.reports,
      breadcrumbLabelKey: StringsManager.navReports,
      body: body,
    );
  }
}

class _ReportsContent extends StatelessWidget {
  const _ReportsContent({required this.provider});

  final ReportsProvider provider;

  String _csvCell(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }

  Future<void> _exportCsv(
    BuildContext context,
    GeneratedReportKind kind,
    ReportsSnapshot snapshot,
    String periodLabel,
  ) async {
    final List<List<String>> rows = <List<String>>[
      <String>[
        StringsManager.reportsCsvColumn.tr(),
        StringsManager.reportsColumnPeriod.tr(),
        StringsManager.reportsCsvValue.tr(),
      ],
      for (final MapEntry<String, String> entry in reportEntries(
        kind,
        snapshot,
      ))
        <String>[entry.key, periodLabel, entry.value],
    ];
    final String text = rows
        .map((List<String> row) => row.map(_csvCell).join(','))
        .join('\n');

    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    String messageKey;
    try {
      await Clipboard.setData(ClipboardData(text: text));
      messageKey = StringsManager.reportsMessageCsvCopied;
    } catch (_) {
      messageKey = StringsManager.reportsMessageCsvFailed;
    }
    if (!context.mounted) {
      return;
    }
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(messageKey.tr())));
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final ReportsSnapshot? snapshot = provider.snapshot;
    final String periodLabel = snapshot == null
        ? ''
        : Formatters.monthRange(snapshot.rangeStart, snapshot.rangeEnd);

    return PageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (provider.isLoading) ...<Widget>[
            const ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(2)),
              child: LinearProgressIndicator(minHeight: 3),
            ),
            const SizedBox(height: ConstantsManager.spaceMd),
          ],
          if (provider.error != null) ...<Widget>[
            InlineErrorBanner(
              message: provider.error!.messageKey.tr(),
              onRetry: provider.retry,
            ),
            const SizedBox(height: ConstantsManager.spaceMd),
          ],
          const PageHeading(
            titleKey: StringsManager.reportsTitle,
            subtitleKey: StringsManager.reportsSubtitle,
          ),
          const SizedBox(height: ConstantsManager.space2xl),
          ReportsFilterBar(
            preset: provider.preset,
            start: provider.start,
            end: provider.end,
            category: provider.category,
            categories: provider.categories,
            reportType: provider.reportType,
            onPresetChanged: provider.setPreset,
            onStartChanged: provider.setStart,
            onEndChanged: provider.setEnd,
            onCategoryChanged: provider.setCategory,
            onReportTypeChanged: provider.setReportType,
          ),
          if (provider.rangeErrorKey != null) ...<Widget>[
            const SizedBox(height: ConstantsManager.spaceMd),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: ConstantsManager.spaceLg,
                vertical: ConstantsManager.spaceSm,
              ),
              decoration: BoxDecoration(
                color: ColorsManager.errorContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: <Widget>[
                  const Icon(
                    Icons.error_outline,
                    size: 18,
                    color: ColorsManager.onErrorContainer,
                  ),
                  const SizedBox(width: ConstantsManager.spaceSm),
                  Expanded(
                    child: Text(
                      provider.rangeErrorKey!.tr(),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: ColorsManager.onErrorContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (snapshot != null) ...<Widget>[
            const SizedBox(height: ConstantsManager.space2xl),
            StatGrid(
              minItemWidth: 170,
              children: <Widget>[
                StatTile(
                  label: StringsManager.reportsKpiTotalBorrowings.tr(),
                  value: Formatters.integer(snapshot.totalBorrowings),
                ),
                StatTile(
                  label: StringsManager.reportsKpiTotalReturns.tr(),
                  value: Formatters.integer(snapshot.totalReturns),
                ),
                StatTile(
                  label: StringsManager.reportsKpiAvgDuration.tr(),
                  value: StringsManager.reportsKpiAvgDays.tr(
                    namedArgs: <String, String>{
                      'value': snapshot.averageDurationDays.toStringAsFixed(1),
                    },
                  ),
                ),
                StatTile(
                  label: StringsManager.reportsKpiOverdueRate.tr(),
                  value: '${Formatters.percent(snapshot.overdueRatePercent)}%',
                  valueColor: ColorsManager.errorText(scheme),
                ),
                StatTile(
                  label: StringsManager.reportsKpiTotalRevenue.tr(),
                  value: Formatters.currency(snapshot.totalRevenue),
                ),
                StatTile(
                  label: StringsManager.reportsKpiActiveMembers.tr(),
                  value: Formatters.integer(snapshot.activeMembers),
                ),
              ],
            ),
            const SizedBox(height: ConstantsManager.space2xl),
            ReportsChartsSection(snapshot: snapshot),
            const SizedBox(height: ConstantsManager.space2xl),
            GeneratedReportsTable(
              reports: provider.visibleReports,
              periodLabel: periodLabel,
              onView: (GeneratedReportKind kind) {
                showDialog<void>(
                  context: context,
                  builder: (BuildContext dialogContext) => ReportPreviewDialog(
                    kind: kind,
                    snapshot: snapshot,
                    periodLabel: periodLabel,
                  ),
                );
              },
              onCsv: (GeneratedReportKind kind) =>
                  _exportCsv(context, kind, snapshot, periodLabel),
            ),
          ],
        ],
      ),
    );
  }
}

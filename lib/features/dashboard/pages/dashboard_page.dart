import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:provider/provider.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/constants/constants_manager.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../shared/models/app_section.dart';
import '../../../shared/providers/navigation_provider.dart';
import '../../../shared/widgets/app_shell.dart';
import '../../../shared/widgets/section_card.dart';
import '../models/dashboard_date_range.dart';
import '../models/dashboard_snapshot.dart';
import '../providers/dashboard_provider.dart';
import '../services/dashboard_service.dart';
import '../widgets/borrowings_chart_card.dart';
import '../widgets/category_chart_card.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/dashboard_kpi_grid.dart';
import '../widgets/notifications_list.dart';
import '../widgets/popular_books_list.dart';
import '../widgets/recent_activity_table.dart';
import '../widgets/revenue_chart_card.dart';
import '../widgets/upcoming_due_list.dart';

/// Dashboard page (View). It only composes layout and forwards user actions
/// to [DashboardProvider].
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<DashboardProvider>(
      create: (BuildContext context) =>
          DashboardProvider(context.read<DashboardService>())..load(),
      child: const _DashboardView(),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    final DashboardProvider provider = context.watch<DashboardProvider>();
    final DashboardSnapshot? snapshot = provider.snapshot;
    final AppException? error = provider.error;

    final Widget body;
    if (snapshot == null && provider.isLoading) {
      body = const _LoadingState();
    } else if (snapshot == null && error != null) {
      body = _ErrorState(
        message: error.messageKey.tr(),
        onRetry: provider.retry,
      );
    } else if (snapshot == null) {
      body = const _LoadingState();
    } else {
      body = _DashboardContent(
        snapshot: snapshot,
        rangePreset: provider.rangePreset,
        isLoading: provider.isLoading,
        errorMessage: error?.messageKey.tr(),
        onRangeChanged: provider.setRangePreset,
        onRetry: provider.retry,
      );
    }

    return AppShell(
      activeSection: AppSection.dashboard,
      breadcrumbLabelKey: StringsManager.navDashboard,
      notificationsCount: snapshot?.notifications.length ?? 0,
      body: body,
    );
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(ConstantsManager.space3xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(strokeWidth: 3),
            ),
            const SizedBox(height: ConstantsManager.spaceLg),
            Text(
              StringsManager.stateLoading.tr(),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(ConstantsManager.space2xl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: SectionCard(
            padding: const EdgeInsets.all(ConstantsManager.space2xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(
                  Icons.cloud_off_outlined,
                  size: 32,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(height: ConstantsManager.spaceMd),
                Text(
                  StringsManager.stateErrorTitle.tr(),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: ConstantsManager.spaceSm),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: ConstantsManager.spaceLg),
                FilledButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh, size: 18),
                  label: Text(StringsManager.actionRetry.tr()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({
    required this.snapshot,
    required this.rangePreset,
    required this.isLoading,
    required this.errorMessage,
    required this.onRangeChanged,
    required this.onRetry,
  });

  final DashboardSnapshot snapshot;
  final DashboardRangePreset rangePreset;
  final bool isLoading;
  final String? errorMessage;
  final ValueChanged<DashboardRangePreset> onRangeChanged;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final double padding = width >= ConstantsManager.wideBreakpoint
            ? ConstantsManager.space3xl
            : width >= ConstantsManager.compactBreakpoint
            ? ConstantsManager.space2xl
            : ConstantsManager.spaceLg;

        return SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1680),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  if (isLoading) ...<Widget>[
                    const ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(2)),
                      child: LinearProgressIndicator(minHeight: 3),
                    ),
                    const SizedBox(height: ConstantsManager.spaceMd),
                  ],
                  if (errorMessage != null) ...<Widget>[
                    _InlineErrorBanner(
                      message: errorMessage!,
                      onRetry: onRetry,
                    ),
                    const SizedBox(height: ConstantsManager.spaceMd),
                  ],
                  DashboardHeader(
                    rangePreset: rangePreset,
                    isLoading: isLoading,
                    canExport: true,
                    onRangeChanged: onRangeChanged,
                    onExport: () => _exportSummary(context, snapshot),
                  ),
                  const SizedBox(height: ConstantsManager.space2xl),
                  DashboardKpiGrid(snapshot: snapshot),
                  const SizedBox(height: ConstantsManager.space2xl),
                  _ChartsSection(snapshot: snapshot),
                  const SizedBox(height: ConstantsManager.space2xl),
                  _SideListsSection(
                    snapshot: snapshot,
                    onViewAll: () => context.read<NavigationProvider>().select(
                      AppSection.borrowings,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _buildSummaryCsv(DashboardSnapshot data) {
    final List<List<String>> rows = <List<String>>[
      <String>[StringsManager.kpiTotalBooks.tr(), '${data.totalCopies}'],
      <String>[StringsManager.kpiTotalMembers.tr(), '${data.totalMembers}'],
      <String>[
        StringsManager.kpiActiveBorrowings.tr(),
        '${data.activeBorrowings}',
      ],
      <String>[
        StringsManager.kpiOverdueBooks.tr(),
        '${data.overdueBorrowings}',
      ],
      <String>[
        StringsManager.kpiAvailableCopies.tr(),
        '${data.availableCopies}',
      ],
      <String>[
        StringsManager.kpiTotalRevenue.tr(),
        data.revenueInRange.toStringAsFixed(2),
      ],
    ];
    return rows
        .map((List<String> row) => row.map(_csvCell).join(','))
        .join('\n');
  }

  String _csvCell(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }

  Future<void> _exportSummary(
    BuildContext context,
    DashboardSnapshot data,
  ) async {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    String messageKey;
    try {
      await Clipboard.setData(ClipboardData(text: _buildSummaryCsv(data)));
      messageKey = StringsManager.messageSummaryCopied;
    } catch (_) {
      messageKey = StringsManager.messageSummaryCopyFailed;
    }
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(messageKey.tr())));
  }
}

class _InlineErrorBanner extends StatelessWidget {
  const _InlineErrorBanner({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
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
              message,
              style: theme.textTheme.bodySmall?.copyWith(
                color: ColorsManager.onErrorContainer,
              ),
            ),
          ),
          TextButton(
            onPressed: onRetry,
            style: TextButton.styleFrom(
              foregroundColor: ColorsManager.onErrorContainer,
            ),
            child: Text(StringsManager.actionRetry.tr()),
          ),
        ],
      ),
    );
  }
}

class _ChartsSection extends StatelessWidget {
  const _ChartsSection({required this.snapshot});

  final DashboardSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final Widget borrowings = BorrowingsChartCard(
      stats: snapshot.monthlyBorrowings,
      rangeStart: snapshot.chartRangeStart,
      rangeEnd: snapshot.chartRangeEnd,
    );
    final Widget categories = CategoryChartCard(
      shares: snapshot.categoryShares,
    );
    final Widget revenue = RevenueChartCard(stats: snapshot.monthlyRevenue);

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        if (width >= 1000) {
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Expanded(flex: 5, child: borrowings),
                const SizedBox(width: ConstantsManager.space2xl),
                Expanded(flex: 3, child: categories),
                const SizedBox(width: ConstantsManager.space2xl),
                Expanded(flex: 4, child: revenue),
              ],
            ),
          );
        }
        if (width >= 720) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Expanded(flex: 5, child: borrowings),
                    const SizedBox(width: ConstantsManager.space2xl),
                    Expanded(flex: 3, child: categories),
                  ],
                ),
              ),
              const SizedBox(height: ConstantsManager.space2xl),
              revenue,
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            borrowings,
            const SizedBox(height: ConstantsManager.space2xl),
            categories,
            const SizedBox(height: ConstantsManager.space2xl),
            revenue,
          ],
        );
      },
    );
  }
}

class _SideListsSection extends StatelessWidget {
  const _SideListsSection({required this.snapshot, required this.onViewAll});

  final DashboardSnapshot snapshot;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final Widget activity = RecentActivityTable(
      items: snapshot.recentActivity,
      onViewAll: onViewAll,
    );
    final Widget sideLists = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        UpcomingDueList(loans: snapshot.upcomingDue),
        const SizedBox(height: ConstantsManager.spaceLg),
        PopularBooksList(books: snapshot.popularBooks),
        const SizedBox(height: ConstantsManager.spaceLg),
        NotificationsList(notifications: snapshot.notifications),
      ],
    );

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth >= 1000) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(flex: 8, child: activity),
              const SizedBox(width: ConstantsManager.space2xl),
              Expanded(flex: 4, child: sideLists),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            activity,
            const SizedBox(height: ConstantsManager.space2xl),
            sideLists,
          ],
        );
      },
    );
  }
}

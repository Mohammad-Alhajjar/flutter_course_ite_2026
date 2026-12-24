import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../models/dashboard_date_range.dart';

/// Page title, subtitle, date range selector and export action.
class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    required this.rangePreset,
    required this.isLoading,
    required this.canExport,
    required this.onRangeChanged,
    required this.onExport,
  });

  final DashboardRangePreset rangePreset;
  final bool isLoading;
  final bool canExport;
  final ValueChanged<DashboardRangePreset> onRangeChanged;
  final VoidCallback onExport;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return Wrap(
      spacing: ConstantsManager.spaceLg,
      runSpacing: ConstantsManager.spaceMd,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: <Widget>[
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                StringsManager.dashboardTitle.tr(),
                style: theme.textTheme.headlineLarge,
              ),
              const SizedBox(height: ConstantsManager.spaceXs),
              Text(
                StringsManager.dashboardSubtitle.tr(),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        Wrap(
          spacing: ConstantsManager.spaceMd,
          runSpacing: ConstantsManager.spaceSm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            _RangeSelector(
              rangePreset: rangePreset,
              isLoading: isLoading,
              onSelected: onRangeChanged,
            ),
            FilledButton.icon(
              onPressed: canExport && !isLoading ? onExport : null,
              icon: const Icon(Icons.download_outlined, size: 18),
              label: Text(StringsManager.actionExportSummary.tr()),
            ),
          ],
        ),
      ],
    );
  }
}

class _RangeSelector extends StatelessWidget {
  const _RangeSelector({
    required this.rangePreset,
    required this.isLoading,
    required this.onSelected,
  });

  final DashboardRangePreset rangePreset;
  final bool isLoading;
  final ValueChanged<DashboardRangePreset> onSelected;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return PopupMenuButton<DashboardRangePreset>(
      enabled: !isLoading,
      tooltip: StringsManager.dashboardDateRangeLabel.tr(),
      onSelected: onSelected,
      position: PopupMenuPosition.under,
      itemBuilder: (BuildContext context) =>
          <PopupMenuEntry<DashboardRangePreset>>[
            for (final DashboardRangePreset preset
                in DashboardRangePreset.values)
              PopupMenuItem<DashboardRangePreset>(
                value: preset,
                height: 40,
                child: Row(
                  children: <Widget>[
                    Icon(
                      preset == rangePreset
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                      size: 16,
                      color: preset == rangePreset
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: ConstantsManager.spaceSm),
                    Flexible(
                      child: Text(
                        _label(preset),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface,
                          fontWeight: preset == rangePreset
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
      child: Container(
        constraints: const BoxConstraints(maxWidth: 340),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.calendar_today_outlined,
              size: 16,
              color: scheme.onSurfaceVariant,
            ),
            const SizedBox(width: ConstantsManager.spaceSm),
            Flexible(
              child: Text(
                _label(rangePreset),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: scheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(width: ConstantsManager.spaceXs),
            Icon(
              Icons.arrow_drop_down,
              size: 20,
              color: scheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }

  String _label(DashboardRangePreset preset) {
    final DashboardDateRange range = DashboardDateRange.resolve(
      preset,
      DateTime.now(),
    );
    switch (preset) {
      case DashboardRangePreset.last30Days:
        return StringsManager.rangeLast30Days.tr(
          namedArgs: <String, String>{
            'start': Formatters.shortDate(range.start),
            'end': Formatters.date(range.end),
          },
        );
      case DashboardRangePreset.fallSemester:
        return StringsManager.rangeFallSemester.tr(
          namedArgs: <String, String>{'year': '${range.start.year}'},
        );
      case DashboardRangePreset.academicYear:
        return StringsManager.rangeAcademicYear.tr(
          namedArgs: <String, String>{'year': '${range.start.year}'},
        );
    }
  }
}

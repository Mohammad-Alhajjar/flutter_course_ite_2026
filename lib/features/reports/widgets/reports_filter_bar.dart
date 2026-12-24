import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/filter_dropdown.dart';
import '../../../shared/widgets/section_card.dart';
import '../../dashboard/models/dashboard_date_range.dart';
import '../providers/reports_provider.dart';

/// Date range, category and report type filters for the reports page.
class ReportsFilterBar extends StatelessWidget {
  const ReportsFilterBar({
    super.key,
    required this.preset,
    required this.start,
    required this.end,
    required this.category,
    required this.categories,
    required this.reportType,
    required this.onPresetChanged,
    required this.onStartChanged,
    required this.onEndChanged,
    required this.onCategoryChanged,
    required this.onReportTypeChanged,
  });

  final DashboardRangePreset preset;
  final DateTime start;
  final DateTime end;
  final String? category;
  final List<String> categories;
  final ReportTypeFilter reportType;
  final ValueChanged<DashboardRangePreset> onPresetChanged;
  final ValueChanged<DateTime> onStartChanged;
  final ValueChanged<DateTime> onEndChanged;
  final ValueChanged<String?> onCategoryChanged;
  final ValueChanged<ReportTypeFilter> onReportTypeChanged;

  String _presetLabel(DashboardRangePreset value) {
    final DashboardDateRange range = DashboardDateRange.resolve(
      value,
      DateTime.now(),
    );
    switch (value) {
      case DashboardRangePreset.last30Days:
        return StringsManager.reportsRangeLast30.tr();
      case DashboardRangePreset.fallSemester:
        return StringsManager.reportsRangeFall.tr(
          namedArgs: <String, String>{
            'range': Formatters.monthRange(range.start, range.end),
          },
        );
      case DashboardRangePreset.academicYear:
        return StringsManager.reportsRangeYear.tr(
          namedArgs: <String, String>{'year': '${range.start.year}'},
        );
    }
  }

  Future<void> _pickDate(
    BuildContext context, {
    required DateTime initial,
    required ValueChanged<DateTime> onPicked,
  }) async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) {
      onPicked(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      padding: const EdgeInsets.all(ConstantsManager.spaceLg),
      child: Wrap(
        spacing: ConstantsManager.spaceMd,
        runSpacing: ConstantsManager.spaceSm,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          FilterDropdown<DashboardRangePreset>(
            label: StringsManager.reportsFilterRange.tr(),
            value: preset,
            maxWidth: 280,
            items: <DropdownMenuItem<DashboardRangePreset>>[
              for (final DashboardRangePreset option
                  in DashboardRangePreset.values)
                DropdownMenuItem<DashboardRangePreset>(
                  value: option,
                  child: Text(_presetLabel(option)),
                ),
            ],
            onChanged: onPresetChanged,
          ),
          Tooltip(
            message: StringsManager.reportsFilterStart.tr(),
            child: OutlinedButton.icon(
              onPressed: () =>
                  _pickDate(context, initial: start, onPicked: onStartChanged),
              icon: const Icon(Icons.calendar_today_outlined, size: 16),
              label: Text(Formatters.date(start)),
            ),
          ),
          Tooltip(
            message: StringsManager.reportsFilterEnd.tr(),
            child: OutlinedButton.icon(
              onPressed: () =>
                  _pickDate(context, initial: end, onPicked: onEndChanged),
              icon: const Icon(Icons.event_outlined, size: 16),
              label: Text(Formatters.date(end)),
            ),
          ),
          FilterDropdown<String?>(
            label: StringsManager.reportsFilterCategory.tr(),
            value: category,
            maxWidth: 220,
            items: <DropdownMenuItem<String?>>[
              DropdownMenuItem<String?>(
                value: null,
                child: Text(StringsManager.booksFilterAllCategories.tr()),
              ),
              for (final String name in categories)
                DropdownMenuItem<String?>(value: name, child: Text(name)),
            ],
            onChanged: onCategoryChanged,
          ),
          FilterDropdown<ReportTypeFilter>(
            label: StringsManager.reportsFilterType.tr(),
            value: reportType,
            maxWidth: 220,
            items: <DropdownMenuItem<ReportTypeFilter>>[
              DropdownMenuItem<ReportTypeFilter>(
                value: ReportTypeFilter.all,
                child: Text(StringsManager.reportsFilterTypeAll.tr()),
              ),
              DropdownMenuItem<ReportTypeFilter>(
                value: ReportTypeFilter.circulation,
                child: Text(StringsManager.reportsCategoryCirculation.tr()),
              ),
              DropdownMenuItem<ReportTypeFilter>(
                value: ReportTypeFilter.financial,
                child: Text(StringsManager.reportsCategoryFinancial.tr()),
              ),
              DropdownMenuItem<ReportTypeFilter>(
                value: ReportTypeFilter.members,
                child: Text(StringsManager.reportsCategoryMembers.tr()),
              ),
            ],
            onChanged: onReportTypeChanged,
          ),
        ],
      ),
    );
  }
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/text_styles.dart';
import '../../../shared/widgets/section_card.dart';
import '../models/monthly_stat.dart';
import 'borrowings_bar_chart.dart';

/// Card with the monthly borrowings bar chart.
class BorrowingsChartCard extends StatelessWidget {
  const BorrowingsChartCard({
    super.key,
    required this.stats,
    required this.rangeStart,
    required this.rangeEnd,
  });

  final List<MonthlyStat> stats;
  final DateTime rangeStart;
  final DateTime rangeEnd;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final double average = stats.isEmpty
        ? 0
        : stats.fold<double>(
                0,
                (double sum, MonthlyStat stat) => sum + stat.value,
              ) /
              stats.length;

    return SectionCard(
      padding: const EdgeInsets.all(ConstantsManager.spaceXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      StringsManager.chartBorrowingsTitle.tr(),
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      StringsManager.chartBorrowingsSubtitle.tr(
                        namedArgs: <String, String>{
                          'range': Formatters.monthRange(rangeStart, rangeEnd),
                        },
                      ),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: ConstantsManager.spaceSm),
              Text(
                StringsManager.chartAveragePerMonth.tr(
                  namedArgs: <String, String>{
                    'value': Formatters.integer(average),
                  },
                ),
                style: theme.textTheme.labelMedium
                    ?.copyWith(color: scheme.primary)
                    .tabular,
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.spaceLg),
          BorrowingsBarChart(stats: stats),
        ],
      ),
    );
  }
}

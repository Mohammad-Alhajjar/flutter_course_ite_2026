import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/text_styles.dart';
import '../../../shared/widgets/section_card.dart';
import '../models/monthly_stat.dart';
import 'revenue_line_chart.dart';

/// Card with the monthly revenue line chart.
class RevenueChartCard extends StatelessWidget {
  const RevenueChartCard({super.key, required this.stats});

  final List<MonthlyStat> stats;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final double total = stats.fold<double>(
      0,
      (double sum, MonthlyStat stat) => sum + stat.value,
    );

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
                      StringsManager.chartRevenueTitle.tr(),
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      StringsManager.chartRevenueSubtitle.tr(),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: ConstantsManager.spaceSm),
              Text(
                StringsManager.chartRevenueTotal.tr(
                  namedArgs: <String, String>{
                    'amount': Formatters.currency(total),
                  },
                ),
                style: theme.textTheme.labelMedium
                    ?.copyWith(color: ColorsManager.warningText(scheme))
                    .tabular,
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.spaceLg),
          RevenueLineChart(stats: stats),
        ],
      ),
    );
  }
}

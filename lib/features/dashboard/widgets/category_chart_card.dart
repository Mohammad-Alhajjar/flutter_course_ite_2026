import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../shared/widgets/section_card.dart';
import '../models/category_share.dart';
import 'category_donut_chart.dart';

/// Card with the books-by-category donut chart.
class CategoryChartCard extends StatelessWidget {
  const CategoryChartCard({super.key, required this.shares});

  final List<CategoryShare> shares;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return SectionCard(
      padding: const EdgeInsets.all(ConstantsManager.spaceXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            StringsManager.chartCategoriesTitle.tr(),
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: ConstantsManager.spaceMd),
          Center(child: CategoryDonutChart(shares: shares)),
        ],
      ),
    );
  }
}

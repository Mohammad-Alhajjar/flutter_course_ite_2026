import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/text_styles.dart';
import '../../../shared/widgets/section_card.dart';
import '../../../shared/widgets/state_views.dart';
import '../models/reports_snapshot.dart';
import 'reports_bar_chart.dart';

/// Pair of charts: borrowings vs returns and most borrowed books.
class ReportsChartsSection extends StatelessWidget {
  const ReportsChartsSection({super.key, required this.snapshot});

  final ReportsSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final Widget comparison = _ComparisonCard(stats: snapshot.monthly);
    final Widget popular = _PopularCard(books: snapshot.popularBooks);

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth >= 960) {
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Expanded(child: comparison),
                const SizedBox(width: ConstantsManager.space2xl),
                Expanded(child: popular),
              ],
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            comparison,
            const SizedBox(height: ConstantsManager.space2xl),
            popular,
          ],
        );
      },
    );
  }
}

class _ComparisonCard extends StatelessWidget {
  const _ComparisonCard({required this.stats});

  final List<ReportMonthStat> stats;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return SectionCard(
      padding: const EdgeInsets.all(ConstantsManager.spaceXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Wrap(
            spacing: ConstantsManager.spaceMd,
            runSpacing: ConstantsManager.spaceSm,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              Text(
                StringsManager.reportsChartBorrowingsTitle.tr(),
                style: theme.textTheme.titleLarge,
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  _legend(
                    theme,
                    scheme.primary,
                    StringsManager.reportsLegendBorrowed.tr(),
                  ),
                  const SizedBox(width: ConstantsManager.spaceMd),
                  _legend(
                    theme,
                    ColorsManager.sageGreen,
                    StringsManager.reportsLegendReturned.tr(),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.spaceLg),
          ReportsBarChart(stats: stats),
        ],
      ),
    );
  }

  Widget _legend(ThemeData theme, Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _PopularCard extends StatelessWidget {
  const _PopularCard({required this.books});

  final List<ReportPopularBook> books;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final List<Color> palette = ColorsManager.chartPalette(scheme);
    int maxLoans = 0;
    for (final ReportPopularBook book in books) {
      if (book.loanCount > maxLoans) {
        maxLoans = book.loanCount;
      }
    }

    return SectionCard(
      padding: const EdgeInsets.all(ConstantsManager.spaceXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            StringsManager.reportsChartPopularTitle.tr(),
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: ConstantsManager.spaceLg),
          if (books.isEmpty)
            EmptyStateMessage(
              message: StringsManager.reportsChartPopularEmpty.tr(),
            )
          else
            for (int i = 0; i < books.length; i++)
              Padding(
                padding: EdgeInsets.only(
                  bottom: i < books.length - 1 ? ConstantsManager.spaceLg : 0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            books[i].title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(width: ConstantsManager.spaceSm),
                        Text(
                          Formatters.integer(books[i].loanCount),
                          style: theme.textTheme.labelMedium
                              ?.copyWith(color: scheme.onSurface)
                              .tabular,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: maxLoans <= 0
                            ? 0
                            : books[i].loanCount / maxLoans,
                        minHeight: 8,
                        backgroundColor: scheme.surfaceContainer,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          palette[i % palette.length],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }
}

import 'dart:math' as math;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../models/dashboard_snapshot.dart';
import 'kpi_card.dart';

/// The six key statistics of the dashboard in a responsive grid.
class DashboardKpiGrid extends StatelessWidget {
  const DashboardKpiGrid({super.key, required this.snapshot});

  final DashboardSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final List<Widget> cards = _buildCards(scheme);

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final int columns = width >= 1050
            ? 6
            : width >= 720
            ? 3
            : width >= 460
            ? 2
            : 1;

        final List<Widget> rows = <Widget>[];
        for (int start = 0; start < cards.length; start += columns) {
          final List<Widget> rowCards = cards.sublist(
            start,
            math.min(start + columns, cards.length),
          );
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  for (int i = 0; i < rowCards.length; i++) ...<Widget>[
                    Expanded(child: rowCards[i]),
                    if (i < rowCards.length - 1)
                      const SizedBox(width: ConstantsManager.spaceLg),
                  ],
                ],
              ),
            ),
          );
          if (start + columns < cards.length) {
            rows.add(const SizedBox(height: ConstantsManager.spaceLg));
          }
        }
        return Column(children: rows);
      },
    );
  }

  List<Widget> _buildCards(ColorScheme scheme) {
    final String countTitles = Formatters.integer(snapshot.totalTitles);
    final String activeMembers = Formatters.integer(snapshot.activeMembers);
    final String pending = Formatters.integer(snapshot.pendingRequests);
    final String overdueRate = Formatters.percent(snapshot.overdueRatePercent);
    final String availability = Formatters.percent(
      snapshot.availabilityPercent,
    );

    return <Widget>[
      KpiCard(
        icon: Icons.menu_book_outlined,
        iconBackground: scheme.secondaryContainer,
        iconForeground: scheme.primary,
        label: StringsManager.kpiTotalBooks.tr(),
        value: Formatters.integer(snapshot.totalCopies),
        secondaryColor: scheme.onSurfaceVariant,
        secondary: StringsManager.kpiTitlesOwned.tr(
          namedArgs: <String, String>{'count': countTitles},
        ),
      ),
      KpiCard(
        icon: Icons.people_outline,
        iconBackground: scheme.secondaryContainer,
        iconForeground: scheme.primary,
        label: StringsManager.kpiTotalMembers.tr(),
        value: Formatters.integer(snapshot.totalMembers),
        secondaryColor: scheme.onSurfaceVariant,
        secondary: StringsManager.kpiActiveMembers.tr(
          namedArgs: <String, String>{'count': activeMembers},
        ),
      ),
      KpiCard(
        icon: Icons.assignment_outlined,
        iconBackground: ColorsManager.infoContainer,
        iconForeground: ColorsManager.onInfoContainer,
        label: StringsManager.kpiActiveBorrowings.tr(),
        value: Formatters.integer(snapshot.activeBorrowings),
        secondaryColor: ColorsManager.infoText(scheme),
        secondary: StringsManager.kpiPendingRequests.tr(
          namedArgs: <String, String>{'count': pending},
        ),
      ),
      KpiCard(
        icon: Icons.warning_amber_rounded,
        iconBackground: ColorsManager.errorContainer,
        iconForeground: ColorsManager.onErrorContainer,
        label: StringsManager.kpiOverdueBooks.tr(),
        value: Formatters.integer(snapshot.overdueBorrowings),
        secondaryColor: ColorsManager.errorText(scheme),
        secondary: StringsManager.kpiOverdueRate.tr(
          namedArgs: <String, String>{'percent': overdueRate},
        ),
      ),
      KpiCard(
        icon: Icons.library_books_outlined,
        iconBackground: ColorsManager.successContainer,
        iconForeground: ColorsManager.onSuccessContainer,
        label: StringsManager.kpiAvailableCopies.tr(),
        value: Formatters.integer(snapshot.availableCopies),
        secondaryColor: ColorsManager.successText(scheme),
        secondary: StringsManager.kpiInStock.tr(
          namedArgs: <String, String>{'percent': availability},
        ),
      ),
      KpiCard(
        icon: Icons.payments_outlined,
        iconBackground: scheme.tertiaryContainer,
        iconForeground: scheme.onTertiaryContainer,
        label: StringsManager.kpiTotalRevenue.tr(),
        value: Formatters.currency(snapshot.revenueInRange),
        secondaryColor: scheme.onSurfaceVariant,
        detail: StringsManager.kpiFeesAndFines.tr(),
      ),
    ];
  }
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/text_styles.dart';
import '../../../shared/widgets/section_card.dart';
import '../models/due_loan.dart';

/// Active loans that are due in the next 48 hours.
class UpcomingDueList extends StatelessWidget {
  const UpcomingDueList({super.key, required this.loans});

  final List<DueLoan> loans;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return SectionCard(
      padding: const EdgeInsets.all(ConstantsManager.spaceXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  StringsManager.dueTitle.tr(),
                  style: theme.textTheme.titleMedium,
                ),
              ),
              const SizedBox(width: ConstantsManager.spaceSm),
              Text(
                StringsManager.dueWindow.tr(),
                style: theme.textTheme.labelMedium
                    ?.copyWith(color: ColorsManager.warningText(scheme))
                    .tabular,
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.spaceSm),
          if (loans.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                StringsManager.dueEmpty.tr(),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            )
          else
            for (int i = 0; i < loans.length; i++) ...<Widget>[
              if (i > 0) Divider(height: 1, color: scheme.outlineVariant),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            loans[i].bookTitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            loans[i].memberName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: ConstantsManager.spaceSm),
                    Text(
                      Formatters.shortDate(loans[i].dueDate),
                      style: theme.textTheme.labelMedium
                          ?.copyWith(color: scheme.onSurfaceVariant)
                          .tabular,
                    ),
                  ],
                ),
              ),
            ],
        ],
      ),
    );
  }
}

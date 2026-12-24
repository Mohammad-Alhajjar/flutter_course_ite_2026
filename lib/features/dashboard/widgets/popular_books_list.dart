import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/text_styles.dart';
import '../../../shared/widgets/section_card.dart';
import '../models/popular_book.dart';

/// Books ranked by how often they were borrowed.
class PopularBooksList extends StatelessWidget {
  const PopularBooksList({super.key, required this.books});

  final List<PopularBook> books;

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
          Text(
            StringsManager.popularTitle.tr(),
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: ConstantsManager.spaceMd),
          if (books.isEmpty)
            Text(
              StringsManager.popularEmpty.tr(),
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            )
          else
            for (int i = 0; i < books.length; i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        '${i + 1}. ${books[i].title}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(width: ConstantsManager.spaceSm),
                    Text(
                      StringsManager.popularLoans.tr(
                        namedArgs: <String, String>{
                          'count': Formatters.integer(books[i].loanCount),
                        },
                      ),
                      style: theme.textTheme.labelMedium
                          ?.copyWith(color: scheme.primary)
                          .tabular,
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }
}

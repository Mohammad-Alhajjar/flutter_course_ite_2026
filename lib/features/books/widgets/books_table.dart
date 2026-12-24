import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/text_styles.dart';
import '../../../shared/widgets/filter_dropdown.dart';
import '../../../shared/widgets/section_card.dart';
import '../../../shared/widgets/state_views.dart';
import '../../../shared/widgets/status_badge.dart';
import '../../../shared/widgets/table_scroll.dart';
import '../models/library_book.dart';

/// Books table with cover initials, status badges, row actions and pagination.
class BooksTable extends StatelessWidget {
  const BooksTable({
    super.key,
    required this.books,
    required this.page,
    required this.pageSize,
    required this.totalFiltered,
    required this.onPageChanged,
    required this.onPageSizeChanged,
    required this.onView,
    required this.onEdit,
    required this.onDelete,
  });

  final List<LibraryBook> books;
  final int page;
  final int pageSize;
  final int totalFiltered;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<int> onPageSizeChanged;
  final ValueChanged<LibraryBook> onView;
  final ValueChanged<LibraryBook> onEdit;
  final ValueChanged<LibraryBook> onDelete;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (books.isEmpty)
            EmptyStateMessage(
              message: StringsManager.booksEmpty.tr(),
              icon: Icons.menu_book_outlined,
            )
          else
            TableScroll(
              minWidth: 960,
              child: _BooksTableBody(
                books: books,
                onView: onView,
                onEdit: onEdit,
                onDelete: onDelete,
              ),
            ),
          Divider(height: 1, color: scheme.outlineVariant),
          _PaginationBar(
            page: page,
            pageSize: pageSize,
            totalFiltered: totalFiltered,
            onPageChanged: onPageChanged,
            onPageSizeChanged: onPageSizeChanged,
          ),
        ],
      ),
    );
  }
}

class _BooksTableBody extends StatelessWidget {
  const _BooksTableBody({
    required this.books,
    required this.onView,
    required this.onEdit,
    required this.onDelete,
  });

  final List<LibraryBook> books;
  final ValueChanged<LibraryBook> onView;
  final ValueChanged<LibraryBook> onEdit;
  final ValueChanged<LibraryBook> onDelete;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final TextStyle? headerStyle = theme.textTheme.labelSmall?.copyWith(
      color: scheme.onSurfaceVariant,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          color: scheme.surfaceContainerLow,
          padding: const EdgeInsets.symmetric(
            horizontal: ConstantsManager.spaceLg,
            vertical: ConstantsManager.spaceMd,
          ),
          child: Row(
            children: <Widget>[
              _header(4, StringsManager.booksColumnBook.tr(), headerStyle),
              _header(3, StringsManager.booksColumnAuthor.tr(), headerStyle),
              _header(2, StringsManager.booksColumnIsbn.tr(), headerStyle),
              _header(3, StringsManager.booksColumnCategory.tr(), headerStyle),
              _header(
                2,
                StringsManager.booksColumnCopies.tr(),
                headerStyle,
                alignEnd: true,
              ),
              _header(
                2,
                StringsManager.booksColumnFee.tr(),
                headerStyle,
                alignEnd: true,
              ),
              _header(3, StringsManager.booksColumnStatus.tr(), headerStyle),
              _header(
                2,
                StringsManager.booksColumnActions.tr(),
                headerStyle,
                alignEnd: true,
              ),
            ],
          ),
        ),
        Divider(height: 1, color: scheme.outlineVariant),
        for (int i = 0; i < books.length; i++) ...<Widget>[
          _BookRow(
            book: books[i],
            onView: () => onView(books[i]),
            onEdit: () => onEdit(books[i]),
            onDelete: () => onDelete(books[i]),
          ),
          if (i < books.length - 1)
            Divider(height: 1, color: scheme.outlineVariant),
        ],
      ],
    );
  }

  Widget _header(
    int flex,
    String label,
    TextStyle? style, {
    bool alignEnd = false,
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(
          end: ConstantsManager.spaceMd,
        ),
        child: Text(
          label.toUpperCase(),
          textAlign: alignEnd ? TextAlign.end : TextAlign.start,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: style,
        ),
      ),
    );
  }
}

class _BookRow extends StatelessWidget {
  const _BookRow({
    required this.book,
    required this.onView,
    required this.onEdit,
    required this.onDelete,
  });

  final LibraryBook book;
  final VoidCallback onView;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final String dash = StringsManager.commonNotAvailable.tr();

    final Widget cell = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onView,
        hoverColor: scheme.surfaceContainerLow,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: ConstantsManager.spaceLg,
            vertical: ConstantsManager.spaceMd,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: ConstantsManager.spaceMd,
                  ),
                  child: Row(
                    children: <Widget>[
                      _CoverTile(book: book),
                      const SizedBox(width: ConstantsManager.spaceMd),
                      Expanded(
                        child: Text(
                          book.title.isEmpty ? dash : book.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              _textCell(
                theme,
                3,
                book.author.isEmpty ? dash : book.author,
                color: scheme.onSurfaceVariant,
              ),
              _textCell(
                theme,
                2,
                book.isbn.isEmpty ? dash : book.isbn,
                color: scheme.onSurfaceVariant,
                tabular: true,
              ),
              _textCell(theme, 3, book.category.isEmpty ? dash : book.category),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: ConstantsManager.spaceMd,
                  ),
                  child: Text(
                    '${book.availableCopies} / ${book.totalCopies}',
                    textAlign: TextAlign.end,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: scheme.onSurface)
                        .tabular,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: ConstantsManager.spaceMd,
                  ),
                  child: Text(
                    Formatters.currency(book.borrowFee),
                    textAlign: TextAlign.end,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: scheme.onSurface)
                        .tabular,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: ConstantsManager.spaceMd,
                  ),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: StatusBadge(
                      label: booksAvailabilityLabel(book.availability),
                      tone: booksAvailabilityTone(book.availability),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: <Widget>[
                    _RowAction(
                      tooltip: StringsManager.booksActionViewDetails.tr(),
                      icon: Icons.visibility_outlined,
                      onPressed: onView,
                    ),
                    _RowAction(
                      tooltip: StringsManager.booksActionEdit.tr(),
                      icon: Icons.edit_outlined,
                      onPressed: onEdit,
                    ),
                    _RowAction(
                      tooltip: StringsManager.booksActionDelete.tr(),
                      icon: Icons.delete_outline,
                      color: ColorsManager.errorText(scheme),
                      onPressed: onDelete,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    return cell;
  }

  Widget _textCell(
    ThemeData theme,
    int flex,
    String text, {
    Color? color,
    bool tabular = false,
  }) {
    TextStyle? style = theme.textTheme.bodySmall?.copyWith(color: color);
    if (tabular) {
      style = style?.tabular;
    }
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(
          end: ConstantsManager.spaceMd,
        ),
        child: Text(
          text,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: style,
        ),
      ),
    );
  }
}

class _CoverTile extends StatelessWidget {
  const _CoverTile({required this.book});

  final LibraryBook book;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String source = book.category.isNotEmpty ? book.category : book.title;
    int hash = 0;
    for (final int unit in source.codeUnits) {
      hash = (hash * 31 + unit) & 0x7fffffff;
    }
    final List<Color> backgrounds = <Color>[
      scheme.primary,
      scheme.secondary,
      scheme.tertiary,
      ColorsManager.info,
    ];
    final List<Color> foregrounds = <Color>[
      scheme.onPrimary,
      scheme.onSecondary,
      scheme.onTertiary,
      ColorsManager.onInfo,
    ];
    final int index = hash % backgrounds.length;
    return Container(
      width: 36,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgrounds[index],
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        _initials(source),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: foregrounds[index],
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String _initials(String value) {
    final List<String> words = value
        .trim()
        .split(RegExp(r'\s+'))
        .where((String word) => word.isNotEmpty)
        .toList();
    if (words.isEmpty) {
      return 'BK';
    }
    if (words.length == 1) {
      final String word = words.first;
      return (word.length >= 2 ? word.substring(0, 2) : word).toUpperCase();
    }
    return '${words.first[0]}${words[1][0]}'.toUpperCase();
  }
}

class _RowAction extends StatelessWidget {
  const _RowAction({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
    this.color,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      color: color,
      visualDensity: VisualDensity.compact,
      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
      padding: EdgeInsets.zero,
    );
  }
}

class _PaginationBar extends StatelessWidget {
  const _PaginationBar({
    required this.page,
    required this.pageSize,
    required this.totalFiltered,
    required this.onPageChanged,
    required this.onPageSizeChanged,
  });

  final int page;
  final int pageSize;
  final int totalFiltered;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<int> onPageSizeChanged;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final int pageCount = totalFiltered <= 0
        ? 1
        : ((totalFiltered - 1) ~/ pageSize) + 1;
    final int start = totalFiltered == 0 ? 0 : (page - 1) * pageSize + 1;
    final int end = (start + pageSize - 1).clamp(0, totalFiltered);

    return Container(
      color: scheme.surfaceContainerLow,
      padding: const EdgeInsets.symmetric(
        horizontal: ConstantsManager.spaceLg,
        vertical: ConstantsManager.spaceMd,
      ),
      child: Wrap(
        spacing: ConstantsManager.spaceMd,
        runSpacing: ConstantsManager.spaceSm,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          Wrap(
            spacing: ConstantsManager.spaceMd,
            runSpacing: ConstantsManager.spaceSm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              Text(
                StringsManager.booksShowingRange.tr(
                  namedArgs: <String, String>{
                    'start': Formatters.integer(start),
                    'end': Formatters.integer(end),
                    'total': Formatters.integer(totalFiltered),
                  },
                ),
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: scheme.onSurfaceVariant)
                    .tabular,
              ),
              FilterDropdown<int>(
                label: StringsManager.booksPerPageLabel.tr(),
                value: pageSize,
                maxWidth: 150,
                items: <DropdownMenuItem<int>>[
                  for (final int option in ConstantsManager.pageSizeOptions)
                    DropdownMenuItem<int>(
                      value: option,
                      child: Text(
                        StringsManager.booksPerPage.tr(
                          namedArgs: <String, String>{'count': '$option'},
                        ),
                      ),
                    ),
                ],
                onChanged: onPageSizeChanged,
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              OutlinedButton(
                onPressed: page > 1 ? () => onPageChanged(page - 1) : null,
                child: Text(StringsManager.booksPrevious.tr()),
              ),
              const SizedBox(width: ConstantsManager.spaceSm),
              for (int i = 1; i <= pageCount && i <= 5; i++) ...<Widget>[
                _PageButton(
                  number: i,
                  active: i == page,
                  onPressed: () => onPageChanged(i),
                ),
                const SizedBox(width: 4),
              ],
              if (pageCount > 5)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    '… $pageCount',
                    style: theme.textTheme.labelSmall
                        ?.copyWith(color: scheme.onSurfaceVariant)
                        .tabular,
                  ),
                ),
              OutlinedButton(
                onPressed: page < pageCount
                    ? () => onPageChanged(page + 1)
                    : null,
                child: Text(StringsManager.booksNext.tr()),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PageButton extends StatelessWidget {
  const _PageButton({
    required this.number,
    required this.active,
    required this.onPressed,
  });

  final int number;
  final bool active;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    return Material(
      color: active ? scheme.primary : scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: active ? scheme.primary : scheme.outlineVariant,
        ),
      ),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            '$number',
            style: theme.textTheme.labelMedium
                ?.copyWith(color: active ? scheme.onPrimary : scheme.onSurface)
                .tabular,
          ),
        ),
      ),
    );
  }
}

/// Translated label for a book availability state.
String booksAvailabilityLabel(BookAvailability availability) =>
    switch (availability) {
      BookAvailability.available =>
        StringsManager.booksAvailabilityAvailable.tr(),
      BookAvailability.partial => StringsManager.booksAvailabilityPartial.tr(),
      BookAvailability.unavailable =>
        StringsManager.booksAvailabilityUnavailable.tr(),
    };

/// Badge tone for a book availability state.
StatusTone booksAvailabilityTone(BookAvailability availability) =>
    switch (availability) {
      BookAvailability.available => StatusTone.success,
      BookAvailability.partial => StatusTone.warning,
      BookAvailability.unavailable => StatusTone.error,
    };

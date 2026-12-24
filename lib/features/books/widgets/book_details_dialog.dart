import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../models/library_book.dart';

/// Shows all stored fields of a book.
class BookDetailsDialog extends StatelessWidget {
  const BookDetailsDialog({super.key, required this.book});

  final LibraryBook book;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final String dash = StringsManager.commonNotAvailable.tr();

    String valueOrDash(String value) => value.isEmpty ? dash : value;

    return AlertDialog(
      title: Text(StringsManager.booksDetailTitle.tr()),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(valueOrDash(book.title), style: theme.textTheme.titleLarge),
              const SizedBox(height: ConstantsManager.spaceMd),
              _row(
                theme,
                scheme,
                StringsManager.booksDetailAuthor.tr(),
                valueOrDash(book.author),
              ),
              _row(
                theme,
                scheme,
                StringsManager.booksDetailCategory.tr(),
                valueOrDash(book.category),
              ),
              _row(
                theme,
                scheme,
                StringsManager.booksDetailIsbn.tr(),
                valueOrDash(book.isbn),
              ),
              _row(
                theme,
                scheme,
                StringsManager.booksDetailCopies.tr(),
                '${book.availableCopies} / ${book.totalCopies}',
              ),
              _row(
                theme,
                scheme,
                StringsManager.booksDetailBorrowed.tr(),
                '${book.borrowedCopies}',
              ),
              _row(
                theme,
                scheme,
                StringsManager.booksDetailFee.tr(),
                Formatters.currency(book.borrowFee),
              ),
              _row(
                theme,
                scheme,
                StringsManager.booksDetailLoans.tr(),
                Formatters.integer(book.borrowCount),
              ),
              if (book.createdAt != null)
                _row(
                  theme,
                  scheme,
                  StringsManager.booksDetailAdded.tr(),
                  Formatters.date(book.createdAt!),
                ),
            ],
          ),
        ),
      ),
      actions: <Widget>[
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(StringsManager.commonClose.tr()),
        ),
      ],
    );
  }

  Widget _row(ThemeData theme, ColorScheme scheme, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(child: Text(value, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}

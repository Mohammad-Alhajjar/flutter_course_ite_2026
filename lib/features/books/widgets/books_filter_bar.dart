import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../shared/widgets/filter_dropdown.dart';
import '../../../shared/widgets/section_card.dart';
import '../models/library_book.dart';
import '../providers/books_provider.dart';

/// Search, category, availability and sort controls for the books table.
class BooksFilterBar extends StatefulWidget {
  const BooksFilterBar({
    super.key,
    required this.searchQuery,
    required this.categories,
    required this.categoryFilter,
    required this.availabilityFilter,
    required this.sort,
    required this.hasActiveFilters,
    required this.onSearchChanged,
    required this.onCategoryChanged,
    required this.onAvailabilityChanged,
    required this.onSortChanged,
    required this.onClear,
  });

  final String searchQuery;
  final List<String> categories;
  final String? categoryFilter;
  final BookAvailability? availabilityFilter;
  final BookSort sort;
  final bool hasActiveFilters;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String?> onCategoryChanged;
  final ValueChanged<BookAvailability?> onAvailabilityChanged;
  final ValueChanged<BookSort> onSortChanged;
  final VoidCallback onClear;

  @override
  State<BooksFilterBar> createState() => _BooksFilterBarState();
}

class _BooksFilterBarState extends State<BooksFilterBar> {
  late final TextEditingController _search;

  @override
  void initState() {
    super.initState();
    _search = TextEditingController(text: widget.searchQuery);
  }

  @override
  void didUpdateWidget(covariant BooksFilterBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.searchQuery != oldWidget.searchQuery &&
        widget.searchQuery != _search.text) {
      _search.text = widget.searchQuery;
    }
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      padding: const EdgeInsets.all(ConstantsManager.spaceLg),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final bool wide = constraints.maxWidth >= 860;
          final Widget search = SizedBox(
            width: wide ? (constraints.maxWidth * 0.28).clamp(220, 360) : null,
            child: TextField(
              controller: _search,
              textInputAction: TextInputAction.search,
              onChanged: widget.onSearchChanged,
              decoration: InputDecoration(
                hintText: StringsManager.booksSearchHint.tr(),
                prefixIcon: const Icon(Icons.search, size: 18),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 36,
                  minHeight: 36,
                ),
              ),
            ),
          );

          final Widget filters = Wrap(
            spacing: ConstantsManager.spaceMd,
            runSpacing: ConstantsManager.spaceSm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              FilterDropdown<String?>(
                label: StringsManager.booksFilterCategoryLabel.tr(),
                value: widget.categoryFilter,
                maxWidth: 220,
                items: <DropdownMenuItem<String?>>[
                  DropdownMenuItem<String?>(
                    value: null,
                    child: Text(StringsManager.booksFilterAllCategories.tr()),
                  ),
                  for (final String category in widget.categories)
                    DropdownMenuItem<String?>(
                      value: category,
                      child: Text(category),
                    ),
                ],
                onChanged: widget.onCategoryChanged,
              ),
              FilterDropdown<BookAvailability?>(
                label: StringsManager.booksFilterAvailabilityLabel.tr(),
                value: widget.availabilityFilter,
                maxWidth: 200,
                items: <DropdownMenuItem<BookAvailability?>>[
                  DropdownMenuItem<BookAvailability?>(
                    value: null,
                    child: Text(StringsManager.booksFilterAllAvailability.tr()),
                  ),
                  DropdownMenuItem<BookAvailability?>(
                    value: BookAvailability.available,
                    child: Text(StringsManager.booksAvailabilityAvailable.tr()),
                  ),
                  DropdownMenuItem<BookAvailability?>(
                    value: BookAvailability.partial,
                    child: Text(StringsManager.booksAvailabilityPartial.tr()),
                  ),
                  DropdownMenuItem<BookAvailability?>(
                    value: BookAvailability.unavailable,
                    child: Text(
                      StringsManager.booksAvailabilityUnavailable.tr(),
                    ),
                  ),
                ],
                onChanged: widget.onAvailabilityChanged,
              ),
              FilterDropdown<BookSort>(
                label: StringsManager.booksFilterSortLabel.tr(),
                value: widget.sort,
                maxWidth: 200,
                items: <DropdownMenuItem<BookSort>>[
                  DropdownMenuItem<BookSort>(
                    value: BookSort.popularity,
                    child: Text(StringsManager.booksSortPopularity.tr()),
                  ),
                  DropdownMenuItem<BookSort>(
                    value: BookSort.title,
                    child: Text(StringsManager.booksSortTitle.tr()),
                  ),
                  DropdownMenuItem<BookSort>(
                    value: BookSort.newest,
                    child: Text(StringsManager.booksSortNewest.tr()),
                  ),
                ],
                onChanged: widget.onSortChanged,
              ),
              TextButton(
                onPressed: widget.hasActiveFilters ? widget.onClear : null,
                child: Text(StringsManager.booksFilterClear.tr()),
              ),
            ],
          );

          if (wide) {
            return Row(
              children: <Widget>[
                search,
                const SizedBox(width: ConstantsManager.spaceMd),
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: filters,
                  ),
                ),
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              search,
              const SizedBox(height: ConstantsManager.spaceMd),
              filters,
            ],
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../domain/entities/book.dart';
import '../../domain/entities/book_category.dart';
import '../../domain/repositories/books_repository.dart';
import '../cubit/books_catalog_cubit.dart';
import '../cubit/books_catalog_state.dart';
import '../widgets/book_card.dart';

/// Filterable, searchable book catalog supporting grid and list layouts.
class BookCatalogPage extends StatefulWidget {
  const BookCatalogPage({
    super.key,
    required this.onOpenBook,
    this.showBackButton = false,
  });

  final ValueChanged<Book> onOpenBook;
  final bool showBackButton;

  @override
  State<BookCatalogPage> createState() => _BookCatalogPageState();
}

class _BookCatalogPageState extends State<BookCatalogPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _categoryTitle(BuildContext context, BookCategory? category) {
    final l10n = context.l10n;
    return switch (category) {
      BookCategory.computerScience => l10n.categoryCsFull,
      BookCategory.literature => l10n.categoryLiterature,
      BookCategory.science => l10n.categoryScience,
      BookCategory.business => l10n.categoryBusiness,
      null => l10n.categoryAll,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return BlocBuilder<BooksCatalogCubit, BooksCatalogState>(
      builder: (context, state) {
        final selectedCategory = switch (state) {
          BooksCatalogLoaded s => s.selectedCategory,
          BooksCatalogEmpty s => s.selectedCategory,
          _ => null,
        };
        final sortOption = switch (state) {
          BooksCatalogLoaded s => s.sortOption,
          BooksCatalogEmpty s => s.sortOption,
          _ => BookSortOption.highestRated,
        };
        final isGridView = switch (state) {
          BooksCatalogLoaded s => s.isGridView,
          BooksCatalogEmpty s => s.isGridView,
          _ => true,
        };
        final count = state is BooksCatalogLoaded ? state.books.length : 0;

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: widget.showBackButton,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _categoryTitle(context, selectedCategory),
                  style: theme.textTheme.titleLarge,
                ),
                Text(
                  l10n.featuredTitlesCount(count),
                  style: theme.textTheme.labelMedium,
                ),
              ],
            ),
            actions: [
              IconButton(
                tooltip: l10n.toggleViewTooltip,
                onPressed: context.read<BooksCatalogCubit>().toggleViewMode,
                icon: Icon(
                  isGridView
                      ? Icons.view_list_rounded
                      : Icons.grid_view_rounded,
                ),
              ),
              const SizedBox(width: AppTokens.spaceSm),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTokens.spaceMd,
                    vertical: AppTokens.spaceSm,
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: context.read<BooksCatalogCubit>().updateQuery,
                    decoration: InputDecoration(
                      hintText: l10n.searchPlaceholder,
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _searchController.text.isEmpty
                          ? null
                          : IconButton(
                              tooltip: l10n.clearFilters,
                              onPressed: () {
                                _searchController.clear();
                                context.read<BooksCatalogCubit>().updateQuery(
                                  '',
                                );
                              },
                              icon: const Icon(Icons.close_rounded),
                            ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 44,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTokens.spaceMd,
                    ),
                    children: [
                      ChoiceChip(
                        label: Text(l10n.sortHighestRated),
                        selected: sortOption == BookSortOption.highestRated,
                        onSelected: (_) => context
                            .read<BooksCatalogCubit>()
                            .updateSort(BookSortOption.highestRated),
                      ),
                      const SizedBox(width: AppTokens.spaceSm),
                      ChoiceChip(
                        label: Text(l10n.sortAvailableOnly),
                        selected: sortOption == BookSortOption.availableOnly,
                        onSelected: (_) => context
                            .read<BooksCatalogCubit>()
                            .updateSort(BookSortOption.availableOnly),
                      ),
                      const SizedBox(width: AppTokens.spaceSm),
                      ChoiceChip(
                        label: Text(l10n.sortLowestFee),
                        selected: sortOption == BookSortOption.lowestFee,
                        onSelected: (_) => context
                            .read<BooksCatalogCubit>()
                            .updateSort(BookSortOption.lowestFee),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTokens.spaceSm),
                Expanded(
                  child: switch (state) {
                    BooksCatalogLoading() => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    BooksCatalogFailure() => Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.error_outline_rounded,
                            size: 48,
                            color: colorScheme.error,
                          ),
                          const SizedBox(height: AppTokens.spaceSm),
                          Text(l10n.authGenericError),
                          const SizedBox(height: AppTokens.spaceSm),
                          FilledButton(
                            onPressed: context
                                .read<BooksCatalogCubit>()
                                .loadBooks,
                            child: Text(l10n.retry),
                          ),
                        ],
                      ),
                    ),
                    BooksCatalogEmpty() => Center(
                      child: Padding(
                        padding: const EdgeInsets.all(AppTokens.spaceLg),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 56,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(height: AppTokens.spaceSm),
                            Text(
                              l10n.emptyBooksTitle,
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(height: AppTokens.spaceXs),
                            Text(
                              l10n.emptyBooksSubtitle,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: AppTokens.spaceMd),
                            OutlinedButton(
                              onPressed: () {
                                _searchController.clear();
                                context
                                    .read<BooksCatalogCubit>()
                                    .clearFilters();
                              },
                              child: Text(l10n.clearFilters),
                            ),
                          ],
                        ),
                      ),
                    ),
                    BooksCatalogLoaded(:final books) =>
                      isGridView
                          ? GridView.builder(
                              padding: const EdgeInsets.all(AppTokens.spaceMd),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: AppTokens.space3,
                                    mainAxisSpacing: AppTokens.space3,
                                    childAspectRatio: 0.62,
                                  ),
                              itemCount: books.length,
                              itemBuilder: (context, index) {
                                final book = books[index];
                                return BookCard(
                                  book: book,
                                  isGrid: true,
                                  onTap: () => widget.onOpenBook(book),
                                  onToggleFavorite: () => context
                                      .read<BooksCatalogCubit>()
                                      .toggleFavorite(book.id),
                                );
                              },
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.all(AppTokens.spaceMd),
                              itemCount: books.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: AppTokens.space3),
                              itemBuilder: (context, index) {
                                final book = books[index];
                                return BookCard(
                                  book: book,
                                  isGrid: false,
                                  onTap: () => widget.onOpenBook(book),
                                  onToggleFavorite: () => context
                                      .read<BooksCatalogCubit>()
                                      .toggleFavorite(book.id),
                                );
                              },
                            ),
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

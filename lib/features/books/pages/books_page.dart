import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/models/app_section.dart';
import '../../../shared/widgets/app_shell.dart';
import '../../../shared/widgets/confirm_dialog.dart';
import '../../../shared/widgets/page_container.dart';
import '../../../shared/widgets/page_heading.dart';
import '../../../shared/widgets/state_views.dart';
import '../../../shared/widgets/stat_grid.dart';
import '../../../shared/widgets/stat_tile.dart';
import '../models/library_book.dart';
import '../providers/books_provider.dart';
import '../services/books_service.dart';
import '../widgets/book_details_dialog.dart';
import '../widgets/book_form_dialog.dart';
import '../widgets/books_filter_bar.dart';
import '../widgets/books_table.dart';

/// Books management page (View).
class BooksPage extends StatelessWidget {
  const BooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<BooksProvider>(
      create: (BuildContext context) =>
          BooksProvider(context.read<BooksService>())..load(),
      child: const _BooksView(),
    );
  }
}

class _BooksView extends StatelessWidget {
  const _BooksView();

  @override
  Widget build(BuildContext context) {
    final BooksProvider provider = context.watch<BooksProvider>();

    final Widget body;
    if (!provider.hasLoaded && provider.isLoading) {
      body = LoadingView(message: StringsManager.statesLoadingGeneric.tr());
    } else if (!provider.hasLoaded && provider.error != null) {
      body = ErrorStateView(
        message: provider.error!.messageKey.tr(),
        onRetry: provider.retry,
      );
    } else {
      body = _BooksContent(provider: provider);
    }

    return AppShell(
      activeSection: AppSection.books,
      breadcrumbLabelKey: StringsManager.navBooks,
      body: body,
    );
  }
}

class _BooksContent extends StatelessWidget {
  const _BooksContent({required this.provider});

  final BooksProvider provider;

  void _showSnack(BuildContext context, String message) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _openForm(BuildContext context, {LibraryBook? book}) async {
    final BooksProvider provider = context.read<BooksProvider>();
    final bool? saved = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) =>
          BookFormDialog(book: book, onSubmit: provider.saveBook),
    );
    if (saved == true && context.mounted) {
      _showSnack(context, StringsManager.booksMessageSaved.tr());
    }
  }

  Future<void> _openDetails(BuildContext context, LibraryBook book) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) => BookDetailsDialog(book: book),
    );
  }

  Future<void> _delete(BuildContext context, LibraryBook book) async {
    final BooksProvider provider = context.read<BooksProvider>();
    final bool confirmed = await showConfirmDialog(
      context,
      title: StringsManager.booksConfirmDeleteTitle.tr(),
      message: StringsManager.booksConfirmDeleteMessage.tr(),
      confirmLabel: StringsManager.booksConfirmDeleteAction.tr(),
      destructive: true,
    );
    if (!confirmed || !context.mounted) {
      return;
    }
    final String? errorKey = await provider.deleteBook(book.id);
    if (!context.mounted) {
      return;
    }
    _showSnack(
      context,
      errorKey == null
          ? StringsManager.booksMessageDeleted.tr()
          : errorKey.tr(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return PageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (provider.isLoading) ...<Widget>[
            const ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(2)),
              child: LinearProgressIndicator(minHeight: 3),
            ),
            const SizedBox(height: ConstantsManager.spaceMd),
          ],
          if (provider.error != null) ...<Widget>[
            InlineErrorBanner(
              message: provider.error!.messageKey.tr(),
              onRetry: provider.retry,
            ),
            const SizedBox(height: ConstantsManager.spaceMd),
          ],
          PageHeading(
            titleKey: StringsManager.booksTitle,
            subtitleKey: StringsManager.booksSubtitle,
            actions: <Widget>[
              FilledButton.icon(
                onPressed: provider.isSaving ? null : () => _openForm(context),
                icon: const Icon(Icons.add, size: 18),
                label: Text(StringsManager.booksAdd.tr()),
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.space2xl),
          StatGrid(
            children: <Widget>[
              StatTile(
                label: StringsManager.booksStatTotalBooks.tr(),
                value: Formatters.integer(provider.totalTitles),
                icon: Icons.library_books_outlined,
                iconBackground: scheme.secondaryContainer,
                iconForeground: scheme.primary,
              ),
              StatTile(
                label: StringsManager.booksStatAvailableCopies.tr(),
                value: Formatters.integer(provider.availableCopies),
                icon: Icons.check_circle_outline,
                iconBackground: ColorsManager.successContainer,
                iconForeground: ColorsManager.onSuccessContainer,
              ),
              StatTile(
                label: StringsManager.booksStatBorrowedCopies.tr(),
                value: Formatters.integer(provider.borrowedCopies),
                icon: Icons.assignment_outlined,
                iconBackground: ColorsManager.infoContainer,
                iconForeground: ColorsManager.onInfoContainer,
              ),
              StatTile(
                label: StringsManager.booksStatOutOfStock.tr(),
                value: Formatters.integer(provider.outOfStockCount),
                icon: Icons.inventory_2_outlined,
                iconBackground: ColorsManager.errorContainer,
                iconForeground: ColorsManager.onErrorContainer,
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.space2xl),
          BooksFilterBar(
            searchQuery: provider.searchQuery,
            categories: provider.categories,
            categoryFilter: provider.categoryFilter,
            availabilityFilter: provider.availabilityFilter,
            sort: provider.sort,
            hasActiveFilters: provider.hasActiveFilters,
            onSearchChanged: provider.setSearch,
            onCategoryChanged: provider.setCategoryFilter,
            onAvailabilityChanged: provider.setAvailabilityFilter,
            onSortChanged: provider.setSort,
            onClear: provider.clearFilters,
          ),
          const SizedBox(height: ConstantsManager.spaceLg),
          BooksTable(
            books: provider.pagedBooks,
            page: provider.page,
            pageSize: provider.pageSize,
            totalFiltered: provider.filteredCount,
            onPageChanged: provider.setPage,
            onPageSizeChanged: provider.setPageSize,
            onView: (LibraryBook book) => _openDetails(context, book),
            onEdit: (LibraryBook book) => _openForm(context, book: book),
            onDelete: (LibraryBook book) => _delete(context, book),
          ),
        ],
      ),
    );
  }
}

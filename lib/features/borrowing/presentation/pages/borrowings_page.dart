import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/book_cover_image.dart';
import '../../../books/presentation/cubit/books_catalog_cubit.dart';
import '../../../home/presentation/cubit/home_cubit.dart';
import '../../domain/entities/borrowing_record.dart';
import '../cubit/borrowings_cubit.dart';
import '../cubit/borrowings_state.dart';

/// Lists the member's active and pending borrowings with due dates and returns.
class BorrowingsPage extends StatelessWidget {
  const BorrowingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final localeName = Localizations.localeOf(context).languageCode;
    final dateFormatter = DateFormat.yMMMd(localeName);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.borrowingsTitle)),
      body: SafeArea(
        child: BlocBuilder<BorrowingsCubit, BorrowingsState>(
          builder: (context, state) {
            return switch (state) {
              BorrowingsLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
              BorrowingsFailure() => Center(
                child: FilledButton(
                  onPressed: context.read<BorrowingsCubit>().loadBorrowings,
                  child: Text(l10n.retry),
                ),
              ),
              BorrowingsEmpty() => Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppTokens.spaceLg),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.auto_stories_outlined,
                        size: 56,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: AppTokens.spaceSm),
                      Text(
                        l10n.borrowingsEmptyTitle,
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppTokens.spaceXs),
                      Text(
                        l10n.borrowingsEmptySubtitle,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
              BorrowingsLoaded(:final records) => ListView.separated(
                padding: const EdgeInsets.all(AppTokens.spaceMd),
                itemCount: records.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppTokens.space3),
                itemBuilder: (context, index) {
                  final record = records[index];
                  final statusLabel = record.status == BorrowingStatus.active
                      ? l10n.statusActive
                      : l10n.statusPending;

                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppTokens.space3),
                      child: Row(
                        children: [
                          BookCoverImage(
                            assetPath: record.book.coverAsset,
                            width: 60,
                            height: 90,
                          ),
                          const SizedBox(width: AppTokens.space3),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  record.book.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleMedium,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  l10n.dueDateLabel(
                                    dateFormatter.format(record.dueDate),
                                  ),
                                  style: theme.textTheme.bodyMedium,
                                ),
                                const SizedBox(height: AppTokens.spaceSm),
                                Wrap(
                                  spacing: AppTokens.spaceSm,
                                  runSpacing: AppTokens.spaceXs,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: AppTokens.spaceSm,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: colorScheme.primaryContainer,
                                        borderRadius: BorderRadius.circular(
                                          AppTokens.radiusFull,
                                        ),
                                      ),
                                      child: Text(
                                        statusLabel,
                                        style: theme.textTheme.labelSmall
                                            ?.copyWith(
                                              color: colorScheme
                                                  .onPrimaryContainer,
                                            ),
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () async {
                                        await context
                                            .read<BorrowingsCubit>()
                                            .returnBook(record.id);
                                        if (!context.mounted) {
                                          return;
                                        }
                                        await context
                                            .read<BooksCatalogCubit>()
                                            .loadBooks();
                                        if (!context.mounted) {
                                          return;
                                        }
                                        await context
                                            .read<HomeCubit>()
                                            .loadDashboard();
                                        if (!context.mounted) {
                                          return;
                                        }
                                        ScaffoldMessenger.of(context)
                                          ..hideCurrentSnackBar()
                                          ..showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                l10n.returnConfirmedMessage,
                                              ),
                                            ),
                                          );
                                      },
                                      child: Text(l10n.returnBookButton),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            };
          },
        ),
      ),
    );
  }
}

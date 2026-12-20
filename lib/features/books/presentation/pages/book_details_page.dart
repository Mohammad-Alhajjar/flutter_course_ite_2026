import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/book_cover_image.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../borrowing/presentation/cubit/borrowings_cubit.dart';
import '../../domain/entities/book.dart';
import '../cubit/books_catalog_cubit.dart';

/// Displays full book metadata, fees, loan period, and borrow/waitlist action.
class BookDetailsPage extends StatefulWidget {
  const BookDetailsPage({super.key, required this.book});

  final Book book;

  @override
  State<BookDetailsPage> createState() => _BookDetailsPageState();
}

class _BookDetailsPageState extends State<BookDetailsPage> {
  bool _submitting = false;

  Future<void> _handleAction() async {
    if (_submitting) {
      return;
    }
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);

    if (!widget.book.isAvailable) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.waitlistConfirmedMessage)));
      return;
    }

    setState(() => _submitting = true);
    final success = await context.read<BorrowingsCubit>().borrowBook(
      widget.book.id,
    );
    if (!mounted) {
      return;
    }
    setState(() => _submitting = false);
    if (success) {
      await context.read<BooksCatalogCubit>().loadBooks();
      if (!mounted) {
        return;
      }
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.borrowConfirmedMessage)));
      Navigator.of(context).pop(true);
    } else {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.authGenericError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final book = widget.book;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.backTooltip,
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(l10n.bookDetailsTitle),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: BookCoverImage(
                  assetPath: book.coverAsset,
                  width: 180,
                  height: 270,
                  borderRadius: AppTokens.borderRadiusMd,
                ),
              ),
              const SizedBox(height: AppTokens.spaceLg),
              Text(
                book.title,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineLarge,
              ),
              const SizedBox(height: AppTokens.spaceXs),
              Text(
                book.author,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: AppTokens.spaceSm),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.star_rounded,
                    size: 20,
                    color: AppColors.warmGold,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    book.rating.toStringAsFixed(1),
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    l10n.reviewsCount(book.reviewsCount),
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceLg),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppTokens.spaceMd),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _MetaColumn(
                        label: l10n.borrowingFeeLabel,
                        value: '\$${book.borrowingFee.toStringAsFixed(2)}',
                      ),
                      _MetaColumn(
                        label: l10n.borrowingDurationLabel,
                        value: l10n.durationDays(book.loanPeriodDays),
                      ),
                      _MetaColumn(
                        label: l10n.isbnLabel,
                        value: book.isbn,
                        forceLtr: true,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Container(
                padding: const EdgeInsets.all(AppTokens.space3),
                decoration: BoxDecoration(
                  color: book.isAvailable
                      ? colorScheme.primaryContainer
                      : colorScheme.surfaceContainer,
                  borderRadius: AppTokens.borderRadiusDefault,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      book.isAvailable
                          ? Icons.check_circle_outline_rounded
                          : Icons.schedule_rounded,
                      size: 18,
                      color: book.isAvailable
                          ? colorScheme.onPrimaryContainer
                          : colorScheme.error,
                    ),
                    const SizedBox(width: AppTokens.spaceSm),
                    Text(
                      book.isAvailable
                          ? l10n.copiesLeftLabel(book.availableCopies)
                          : l10n.unavailableBadge,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: book.isAvailable
                            ? colorScheme.onPrimaryContainer
                            : colorScheme.error,
                      ),
                    ),
                  ],
                ),
              ),
              if (book.description.isNotEmpty) ...[
                const SizedBox(height: AppTokens.spaceLg),
                Text(book.description, style: theme.textTheme.bodyLarge),
              ],
              const SizedBox(height: AppTokens.spaceLg),
              PrimaryButton(
                label: book.isAvailable
                    ? l10n.borrowNowButton
                    : l10n.reserveWaitlistButton,
                isLoading: _submitting,
                onPressed: _handleAction,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaColumn extends StatelessWidget {
  const _MetaColumn({
    required this.label,
    required this.value,
    this.forceLtr = false,
  });

  final String label;
  final String value;
  final bool forceLtr;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final valueWidget = Text(
      value,
      style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
    );

    return Flexible(
      child: Column(
        children: [
          Text(label, style: theme.textTheme.labelSmall),
          const SizedBox(height: 4),
          if (forceLtr)
            Directionality(
              textDirection: TextDirection.ltr,
              child: FittedBox(fit: BoxFit.scaleDown, child: valueWidget),
            )
          else
            valueWidget,
        ],
      ),
    );
  }
}

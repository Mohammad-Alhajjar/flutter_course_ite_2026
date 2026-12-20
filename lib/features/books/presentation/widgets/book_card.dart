import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/book_cover_image.dart';
import '../../domain/entities/book.dart';

/// Displays a book item in either grid or list layout for the catalog.
class BookCard extends StatelessWidget {
  const BookCard({
    super.key,
    required this.book,
    required this.isGrid,
    required this.onTap,
    required this.onToggleFavorite,
  });

  final Book book;
  final bool isGrid;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final availabilityText = !book.isAvailable
        ? l10n.unavailableBadge
        : book.availableCopies == 1
        ? l10n.oneLeftLabel
        : l10n.availableBadge;

    if (!isGrid) {
      return Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: AppTokens.borderRadiusMd,
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.space3),
            child: Row(
              children: [
                BookCoverImage(
                  assetPath: book.coverAsset,
                  width: 68,
                  height: 100,
                  opacity: book.isAvailable ? 1.0 : 0.72,
                ),
                const SizedBox(width: AppTokens.space3),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        book.author,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelMedium,
                      ),
                      const SizedBox(height: AppTokens.spaceSm),
                      _RatingRow(book: book),
                      const SizedBox(height: AppTokens.spaceSm),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _AvailabilityPill(
                            label: availabilityText,
                            isAvailable: book.isAvailable,
                          ),
                          Text(
                            '\$${book.borrowingFee.toStringAsFixed(2)}',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: book.isAvailable
                                  ? colorScheme.primary
                                  : colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: l10n.favoriteTooltip,
                  onPressed: onToggleFavorite,
                  icon: Icon(
                    book.isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: book.isFavorite
                        ? colorScheme.error
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppTokens.borderRadiusMd,
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.space3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    BookCoverImage(
                      assetPath: book.coverAsset,
                      opacity: book.isAvailable ? 1.0 : 0.72,
                    ),
                    PositionedDirectional(
                      top: 6,
                      end: 6,
                      child: Material(
                        color: colorScheme.surface.withValues(alpha: 0.92),
                        shape: CircleBorder(
                          side: BorderSide(color: colorScheme.outline),
                        ),
                        child: IconButton(
                          tooltip: l10n.favoriteTooltip,
                          constraints: const BoxConstraints(
                            minWidth: 36,
                            minHeight: 36,
                          ),
                          padding: EdgeInsets.zero,
                          iconSize: 18,
                          onPressed: onToggleFavorite,
                          icon: Icon(
                            book.isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: book.isFavorite
                                ? colorScheme.error
                                : colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTokens.spaceSm),
              Text(
                book.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                book.author,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall,
              ),
              const SizedBox(height: AppTokens.spaceXs),
              _RatingRow(book: book),
              const SizedBox(height: AppTokens.spaceSm),
              Divider(height: 1, color: colorScheme.outline),
              const SizedBox(height: AppTokens.spaceSm),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: _AvailabilityPill(
                      label: availabilityText,
                      isAvailable: book.isAvailable,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '\$${book.borrowingFee.toStringAsFixed(2)}',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: book.isAvailable
                          ? colorScheme.primary
                          : colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RatingRow extends StatelessWidget {
  const _RatingRow({required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        const Icon(Icons.star_rounded, size: 16, color: AppColors.warmGold),
        const SizedBox(width: 2),
        Text(
          book.rating.toStringAsFixed(1),
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(width: 4),
        Text('(${book.reviewsCount})', style: theme.textTheme.labelSmall),
      ],
    );
  }
}

class _AvailabilityPill extends StatelessWidget {
  const _AvailabilityPill({required this.label, required this.isAvailable});

  final String label;
  final bool isAvailable;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTokens.spaceSm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: isAvailable
            ? colorScheme.primaryContainer
            : colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppTokens.radiusFull),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: isAvailable
              ? colorScheme.onPrimaryContainer
              : colorScheme.error,
        ),
      ),
    );
  }
}

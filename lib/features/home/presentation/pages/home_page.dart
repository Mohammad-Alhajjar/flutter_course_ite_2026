import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/book_cover_image.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../books/domain/entities/book.dart';
import '../../../books/domain/entities/book_category.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';

/// Home dashboard matching `08_home_dashboard/code.html`.
class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.onOpenCatalog,
    required this.onOpenCategory,
    required this.onOpenBorrowings,
    required this.onOpenBook,
  });

  final VoidCallback onOpenCatalog;
  final ValueChanged<BookCategory> onOpenCategory;
  final VoidCallback onOpenBorrowings;
  final ValueChanged<Book> onOpenBook;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final localeName = Localizations.localeOf(context).languageCode;
    final dateFormatter = DateFormat.yMMMd(localeName);

    final authState = context.watch<AuthCubit>().state;
    final userName = authState is AuthAuthenticated
        ? authState.user.fullName
        : 'Tariq Al-Mansoor';
    final avatarAsset = authState is AuthAuthenticated
        ? (authState.user.avatarAsset ?? AppAssets.avatarStudent)
        : AppAssets.avatarStudent;

    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeInitial || state is HomeLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is HomeFailure) {
              return Center(
                child: FilledButton(
                  onPressed: context.read<HomeCubit>().loadDashboard,
                  child: Text(l10n.retry),
                ),
              );
            }

            final data = state as HomeLoaded;
            final nextDue = data.activeBorrowings.firstOrNull?.dueDate;

            return RefreshIndicator(
              onRefresh: context.read<HomeCubit>().loadDashboard,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppTokens.spaceMd,
                  AppTokens.spaceMd,
                  AppTokens.spaceMd,
                  AppTokens.spaceLg,
                ),
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundImage: AssetImage(avatarAsset),
                        backgroundColor: colorScheme.surfaceContainer,
                      ),
                      const SizedBox(width: AppTokens.space3),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.goodMorning,
                              style: theme.textTheme.labelMedium,
                            ),
                            Text(
                              userName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleLarge,
                            ),
                          ],
                        ),
                      ),
                      Badge.count(
                        count: data.unreadNotifications,
                        isLabelVisible: data.unreadNotifications > 0,
                        child: IconButton.outlined(
                          tooltip: l10n.notificationsTooltip,
                          onPressed: () {
                            context.read<HomeCubit>().markNotificationsRead();
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(l10n.notificationsEmpty),
                                ),
                              );
                          },
                          icon: const Icon(Icons.notifications_outlined),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  InkWell(
                    onTap: onOpenCatalog,
                    borderRadius: BorderRadius.circular(AppTokens.radiusFull),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 48),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTokens.spaceMd,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(
                          AppTokens.radiusFull,
                        ),
                        border: Border.all(color: colorScheme.outline),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.search_rounded,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: AppTokens.space3),
                          Expanded(
                            child: Text(
                              l10n.searchPlaceholder,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                          Icon(Icons.tune_rounded, color: colorScheme.primary),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppTokens.spaceLg),
                  Container(
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.darkSurfaceContainer
                          : AppColors.forestGreen,
                      borderRadius: AppTokens.borderRadiusMd,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.activeBorrowingsLabel,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: isDark
                                      ? AppColors.warmGold
                                      : AppColors.sageGreen,
                                ),
                              ),
                              const SizedBox(height: AppTokens.spaceXs),
                              Text(
                                l10n.booksBorrowedCount(
                                  data.activeBorrowings.length,
                                ),
                                style: theme.textTheme.titleLarge?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: AppTokens.spaceXs),
                              Text(
                                nextDue != null
                                    ? l10n.nextDueLabel(
                                        dateFormatter.format(nextDue),
                                      )
                                    : l10n.noActiveDueDate,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: isDark
                                      ? AppColors.darkOnSurfaceVariant
                                      : AppColors.lightPrimaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppTokens.space3),
                        FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.warmGold,
                            foregroundColor: AppColors.lightOnSurface,
                            minimumSize: const Size(84, 44),
                          ),
                          onPressed: onOpenBorrowings,
                          child: Text(l10n.trackButton),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppTokens.spaceLg),
                  _SectionHeader(
                    title: l10n.categoriesTitle,
                    actionLabel: l10n.seeAll,
                    onAction: onOpenCatalog,
                  ),
                  const SizedBox(height: AppTokens.space3),
                  Row(
                    children: [
                      _CategoryChip(
                        icon: Icons.code_rounded,
                        label: l10n.categoryCs,
                        onTap: () =>
                            onOpenCategory(BookCategory.computerScience),
                      ),
                      const SizedBox(width: AppTokens.spaceSm),
                      _CategoryChip(
                        icon: Icons.auto_stories_rounded,
                        label: l10n.categoryLiterature,
                        onTap: () => onOpenCategory(BookCategory.literature),
                      ),
                      const SizedBox(width: AppTokens.spaceSm),
                      _CategoryChip(
                        icon: Icons.science_rounded,
                        label: l10n.categoryScience,
                        onTap: () => onOpenCategory(BookCategory.science),
                      ),
                      const SizedBox(width: AppTokens.spaceSm),
                      _CategoryChip(
                        icon: Icons.business_center_rounded,
                        label: l10n.categoryBusiness,
                        onTap: () => onOpenCategory(BookCategory.business),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTokens.spaceLg),
                  _SectionHeader(title: l10n.featuredBooksTitle),
                  const SizedBox(height: AppTokens.space3),
                  SizedBox(
                    height: 280,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: data.featuredBooks.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(width: AppTokens.space3),
                      itemBuilder: (context, index) {
                        final book = data.featuredBooks[index];
                        return SizedBox(
                          width: 158,
                          child: Card(
                            child: InkWell(
                              onTap: () => onOpenBook(book),
                              borderRadius: AppTokens.borderRadiusMd,
                              child: Padding(
                                padding: const EdgeInsets.all(AppTokens.space3),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: BookCoverImage(
                                        assetPath: book.coverAsset,
                                        width: double.infinity,
                                      ),
                                    ),
                                    const SizedBox(height: AppTokens.spaceSm),
                                    Text(
                                      book.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.labelLarge
                                          ?.copyWith(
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
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.star_rounded,
                                              size: 16,
                                              color: AppColors.warmGold,
                                            ),
                                            const SizedBox(width: 2),
                                            Text(
                                              book.rating.toStringAsFixed(1),
                                              style: theme.textTheme.labelSmall
                                                  ?.copyWith(
                                                    color:
                                                        colorScheme.onSurface,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          '\$${book.borrowingFee.toStringAsFixed(2)}',
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                                color: colorScheme.primary,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  if (data.popularBook != null) ...[
                    const SizedBox(height: AppTokens.spaceLg),
                    _SectionHeader(
                      title: l10n.popularNowTitle,
                      actionLabel: l10n.exploreLink,
                      onAction: onOpenCatalog,
                    ),
                    const SizedBox(height: AppTokens.space3),
                    _PopularBookTile(
                      book: data.popularBook!,
                      onTap: () => onOpenBook(data.popularBook!),
                    ),
                  ],
                  if (data.newArrivalBook != null ||
                      data.recommendedBook != null) ...[
                    const SizedBox(height: AppTokens.spaceLg),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (data.newArrivalBook != null)
                          Expanded(
                            child: _MiniHighlightCard(
                              badge: l10n.newArrivalBadge,
                              book: data.newArrivalBook!,
                              onTap: () => onOpenBook(data.newArrivalBook!),
                            ),
                          ),
                        if (data.newArrivalBook != null &&
                            data.recommendedBook != null)
                          const SizedBox(width: AppTokens.space3),
                        if (data.recommendedBook != null)
                          Expanded(
                            child: _MiniHighlightCard(
                              badge: l10n.recommendedBadge,
                              book: data.recommendedBook!,
                              onTap: () => onOpenBook(data.recommendedBook!),
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.actionLabel, this.onAction});

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: theme.textTheme.titleLarge),
        if (actionLabel != null && onAction != null)
          TextButton(onPressed: onAction, child: Text(actionLabel!)),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Expanded(
      child: Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: AppTokens.borderRadiusMd,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppTokens.space3,
              horizontal: AppTokens.spaceXs,
            ),
            child: Column(
              children: [
                Icon(icon, color: colorScheme.primary, size: 22),
                const SizedBox(height: AppTokens.spaceXs),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PopularBookTile extends StatelessWidget {
  const _PopularBookTile({required this.book, required this.onTap});

  final Book book;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppTokens.borderRadiusMd,
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.space3),
          child: Row(
            children: [
              BookCoverImage(assetPath: book.coverAsset, width: 64, height: 96),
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
                      '${book.author} • ${l10n.reviewsCount(book.reviewsCount)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: AppTokens.spaceSm),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                            l10n.copiesLeftLabel(book.availableCopies),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                        Text(
                          '\$${book.borrowingFee.toStringAsFixed(2)}',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniHighlightCard extends StatelessWidget {
  const _MiniHighlightCard({
    required this.badge,
    required this.book,
    required this.onTap,
  });

  final String badge;
  final Book book;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final subtitle = book.isAvailable
        ? '\$${book.borrowingFee.toStringAsFixed(2)} • ${book.loanPeriodDays}d'
        : '${l10n.waitlistLabel} • \$${book.borrowingFee.toStringAsFixed(2)}';

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppTokens.borderRadiusMd,
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.space3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTokens.spaceSm,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppTokens.radiusFull),
                ),
                child: Text(badge, style: theme.textTheme.labelSmall),
              ),
              const SizedBox(height: AppTokens.spaceSm),
              AspectRatio(
                aspectRatio: 2 / 3,
                child: BookCoverImage(assetPath: book.coverAsset),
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
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: book.isAvailable
                      ? colorScheme.primary
                      : colorScheme.error,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

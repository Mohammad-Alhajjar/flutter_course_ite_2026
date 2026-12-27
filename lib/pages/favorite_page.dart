import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/resources/app_colors.dart';
import '../core/resources/app_sizes.dart';
import '../providers/favorite_provider.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  /// Builds the favorite product list with an empty state.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Favorites')),
      body: Consumer<FavoriteProvider>(
        builder: (context, provider, child) {
          if (provider.favoriteProducts.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 88,
                    height: 88,
                    decoration: const BoxDecoration(
                      color: AppColors.favoriteSoft,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.favorite_border_rounded,
                      size: 40,
                      color: AppColors.favorite,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No Favorite Products Yet!',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.pagePadding,
              8,
              AppSizes.pagePadding,
              24,
            ),
            // length: returns the number of items in the list.
            itemCount: provider.favoriteProducts.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              // [index]: returns the item at that position in the list.
              final product = provider.favoriteProducts[index];

              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(AppSizes.radius),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.shadow,
                      blurRadius: 16,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                      child: Container(
                        width: 64,
                        height: 64,
                        padding: const EdgeInsets.all(8),
                        color: AppColors.imageBackground,
                        child: Image.network(
                          product.image,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.image_not_supported_outlined,
                              color: AppColors.textSecondary,
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '\$${product.price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.price,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Material(
                      color: AppColors.favoriteSoft,
                      borderRadius: BorderRadius.circular(
                        AppSizes.radiusSmall,
                      ),
                      child: InkWell(
                        onTap: () {
                          provider.toggleFavorite(product: product);
                        },
                        borderRadius: BorderRadius.circular(
                          AppSizes.radiusSmall,
                        ),
                        child: const SizedBox(
                          width: AppSizes.actionButton,
                          height: AppSizes.actionButton,
                          child: Icon(
                            Icons.favorite_rounded,
                            size: 21,
                            color: AppColors.favorite,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/favorite_bloc/favorite_bloc.dart';
import '../core/resources/app_colors.dart';
import '../core/resources/app_sizes.dart';
import '../widgets/cart_button.dart';
import '../widgets/empty_favorite.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  /// Builds the list of favorite products.
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteBloc, FavoriteState>(
      builder: (context, state) {
        if (state is FavoriteLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is FavoriteError) {
          return Center(
            child: Text(
              state.message,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          );
        }

        if (state is FavoriteLoaded) {
          if (state.favoriteProducts.isEmpty) {
            return const EmptyFavorites();
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppSizes.pagePadding),
            itemCount: state.favoriteProducts.length,
            // Builds one card for each favorite product.
            itemBuilder: (context, index) {
              final product = state.favoriteProducts[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(AppSizes.radius),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.shadow,
                      blurRadius: 14,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 76,
                      height: 76,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.imageBackground,
                        borderRadius: BorderRadius.circular(
                          AppSizes.radiusSmall,
                        ),
                      ),
                      child: Image.network(
                        product.image,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.image_not_supported,
                            color: AppColors.textSecondary,
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '\$${product.price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: AppColors.price,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        IconButton(
                          // Removes the product from favorites.
                          tooltip: 'Remove from favorites',
                          onPressed: () {
                            context.read<FavoriteBloc>().add(
                              ToggleFavorite(product: product),
                            );
                          },
                          icon: const Icon(Icons.favorite_rounded),
                          style: IconButton.styleFrom(
                            backgroundColor: AppColors.favoriteSoft,
                            foregroundColor: AppColors.favorite,
                            minimumSize: const Size(40, 40),
                            padding: EdgeInsets.zero,
                            iconSize: 20,
                          ),
                        ),
                        const SizedBox(height: 8),
                        CartButton(product: product),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        }

        return const SizedBox();
      },
    );
  }
}

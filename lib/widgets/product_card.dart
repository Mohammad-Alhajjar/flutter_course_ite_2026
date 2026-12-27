import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/resources/app_colors.dart';
import '../core/resources/app_sizes.dart';
import '../models/product_model.dart';
import 'cart_button.dart';
import '../providers/cart_provider.dart';
import '../providers/favorite_provider.dart';
import 'icon_action.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final ProductModel product;

  /// Builds the product card with its favorite and add-to-cart controls.
  @override
  Widget build(BuildContext context) {
    
    return Consumer2<FavoriteProvider, CartProvider>(
      builder: (context, favoriteProvider, cartProvider, _) {
        
        final isFavorite = favoriteProvider.isProductFavorite(product);

        final inCart = cartProvider.isProductInCart(product.id);

        final quantity = cartProvider.getProductQuantity(product.id);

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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                child: Container(
                  width: AppSizes.imageBox,
                  height: AppSizes.imageBox,
                  padding: const EdgeInsets.all(10),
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
                      product.category.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.6,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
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
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 16,
                          color: AppColors.star,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          product.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '\$${product.price.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.price,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        IconAction(
                          icon: isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: isFavorite
                              ? AppColors.favorite
                              : AppColors.textSecondary,
                          background: isFavorite
                              ? AppColors.favoriteSoft
                              : AppColors.imageBackground,
                          tooltip: isFavorite
                              ? 'Remove from favorites'
                              : 'Add to favorites',
                          onTap: () {
                            favoriteProvider.toggleFavorite(product: product);
                          },
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: CartButton(
                            inCart: inCart,
                            quantity: quantity,
                            onTap: () {
                              cartProvider.addToCart(product: product);

                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      inCart
                                          ? 'Quantity updated in cart'
                                          : 'Product added to cart',
                                    ),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

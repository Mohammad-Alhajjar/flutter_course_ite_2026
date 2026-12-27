
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/resources/app_colors.dart';
import '../core/resources/app_sizes.dart';
import '../models/cart_model.dart';
import '../providers/cart_provider.dart';
import 'quantity_button.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({super.key, required this.item});

  final CartModel item;
  // final CartProvider provider;

  /// Builds one cart item card with quantity controls and a delete button.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: context.read<CartProvider>(),
      child: Container(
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
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                  child: Container(
                    width: 64,
                    height: 64,
                    padding: const EdgeInsets.all(8),
                    color: AppColors.imageBackground,
                    child: Image.network(
                      item.product.image,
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
                        item.product.title,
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
                        '\$${item.product.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.price,
                        ),
                      ),
                    ],
                  ),
                ),
                Material(
                  color: AppColors.favoriteSoft,
                  borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                  child: InkWell(
                    onTap: () {
                      context.read<CartProvider>().removeFromCart(itemId: item.product.id);
                    },
                    borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                    child: const SizedBox(
                      width: 36,
                      height: 36,
                      child: Icon(
                        Icons.delete_outline_rounded,
                        size: 20,
                        color: AppColors.favorite,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Text(
                  '\$${(item.product.price * item.quantity).toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
                const Spacer(),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.imageBackground,
                    borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                  ),
                  child: Row(
                    children: [
                      QuantityButton(
                        icon: Icons.remove_rounded,
                        onTap: () {
                          context.read<CartProvider>().updateQuantity(
                            productId: item.product.id,
                            newQuantity: item.quantity - 1,
                          );
                        },
                      ),
                      SizedBox(
                        width: 28,
                        child: Text(
                          '${item.quantity}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      QuantityButton(
                        icon: Icons.add_rounded,
                        onTap: () {
                          context.read<CartProvider>().updateQuantity(
                            productId: item.product.id,
                            newQuantity: item.quantity + 1,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}



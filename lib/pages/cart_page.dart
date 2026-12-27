import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/cart_bloc/cart_bloc.dart';
import '../core/resources/app_colors.dart';
import '../core/resources/app_sizes.dart';
import '../widgets/empty_cart.dart';
import '../widgets/quantity_button.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  /// Builds the cart list and the total summary.
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        if (state is CartLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is CartError) {
          return Center(
            child: Text(
              state.message,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          );
        } else if (state is CartLoaded) {
          if (state.cartItems.isEmpty) {
            return const EmptyCart();
          } else {
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppSizes.pagePadding),
                    itemCount: state.cartItems.length,
                    // Builds one card for each cart item.
                    itemBuilder: (context, index) {
                      final item = state.cartItems[index];
                      final product = item.product;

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
                                  const SizedBox(height: 4),
                                  Text(
                                    '\$${product.price.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      color: AppColors.price,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.imageBackground,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        QuantityButton(
                                          icon: Icons.remove_rounded,
                                          // Decreases the quantity by one.
                                          onPressed: () {
                                            context.read<CartBloc>().add(
                                              UpdateQuantity(
                                                productId: product.id,
                                                newQuantity: item.quantity - 1,
                                              ),
                                            );
                                          },
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                          ),
                                          child: Text(
                                            '${item.quantity}',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.textPrimary,
                                            ),
                                          ),
                                        ),
                                        QuantityButton(
                                          icon: Icons.add_rounded,
                                          // Increases the quantity by one.
                                          onPressed: () {
                                            context.read<CartBloc>().add(
                                              UpdateQuantity(
                                                productId: product.id,
                                                newQuantity: item.quantity + 1,
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              // Removes the product from the cart.
                              tooltip: 'Remove from cart',
                              onPressed: () {
                                context.read<CartBloc>().add(
                                  RemoveFromCart(productId: product.id),
                                );
                              },
                              icon: const Icon(Icons.delete_outline_rounded),
                              style: IconButton.styleFrom(
                                backgroundColor: AppColors.favoriteSoft,
                                foregroundColor: AppColors.favorite,
                                minimumSize: const Size(40, 40),
                                padding: EdgeInsets.zero,
                                iconSize: 20,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                // Cart summary
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(
                    AppSizes.pagePadding,
                    0,
                    AppSizes.pagePadding,
                    AppSizes.pagePadding,
                  ),
                  padding: const EdgeInsets.all(18),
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
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total quantity',
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                          Text(
                            '${state.totalQuantity}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: Divider(height: 1),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total price',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            '\$${state.totalPrice.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: AppColors.price,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          }
        }
        return const SizedBox();
      },
    );
  }
}





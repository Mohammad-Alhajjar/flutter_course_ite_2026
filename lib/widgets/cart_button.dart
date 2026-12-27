import 'package:flutter/material.dart';

import '../core/resources/app_sizes.dart';
import '../core/resources/app_colors.dart';

class CartButton extends StatelessWidget {
  const CartButton({
    super.key,
    required this.inCart,
    required this.quantity,
    required this.onTap,
  });

  final bool inCart;
  final int quantity;
  final VoidCallback onTap;

  /// Builds the cart button with a different look when the product is in cart.
  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onTap,
      icon: Icon(
        inCart ? Icons.shopping_cart_checkout_rounded : Icons.add_shopping_cart,
        size: 18,
      ),
      label: Text(
        inCart ? 'In Cart ($quantity)' : 'Add to Cart',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      style: FilledButton.styleFrom(
        backgroundColor: inCart ? AppColors.inCart : AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        minimumSize: const Size(0, AppSizes.actionButton),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
        ),
        textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      ),
    );
  }
}

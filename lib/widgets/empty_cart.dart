import 'package:flutter/material.dart';

import '../core/resources/app_colors.dart';

class EmptyCart extends StatelessWidget {
  const EmptyCart({super.key});

  /// Builds a message that shows when the cart is empty.
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 56,
            color: AppColors.textSecondary,
          ),
          SizedBox(height: 12),
          Text(
            'Your cart is empty',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
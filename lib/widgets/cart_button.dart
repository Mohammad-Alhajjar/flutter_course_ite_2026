import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/cart_bloc/cart_bloc.dart';
import '../core/resources/app_colors.dart';
import '../models/product_model.dart';

/// Shows an "add to cart" button that changes when the product is in the cart.
class CartButton extends StatelessWidget {
  final ProductModel product;

  const CartButton({super.key, required this.product});

  /// Builds the button and changes its icon when the product is in the cart.
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        final inCart = state is CartLoaded && state.isInCart(product);

        return IconButton(
          tooltip: inCart ? 'In cart' : 'Add to cart',
          // Adds the product to the cart and shows a short message.
          onPressed: () {
            context.read<CartBloc>().add(AddToCart(product: product));

            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(
                    inCart ? 'Quantity increased' : 'Product added to cart',
                  ),
                  duration: const Duration(seconds: 1),
                ),
              );
          },
          icon: Icon(
            inCart ? Icons.shopping_cart_rounded : Icons.add_shopping_cart,
          ),
          style: IconButton.styleFrom(
            backgroundColor: inCart
                ? AppColors.inCart.withValues(alpha: 0.12)
                : AppColors.primarySoft,
            foregroundColor: inCart ? AppColors.inCart : AppColors.primary,
            minimumSize: const Size(40, 40),
            padding: EdgeInsets.zero,
            iconSize: 20,
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/product_bloc/product_bloc.dart';
import '../core/resources/app_colors.dart';
import '../core/resources/app_sizes.dart';
import '../services/product_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  /// Builds the product grid for the loaded products.
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        if (state is ProductLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ProductError) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.cloud_off_rounded,
                  size: 48,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(height: 12),
                Text(
                  state.message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  // Reloads the products from the API.
                  onPressed: () {
                    context.read<ProductBloc>().add(GetAllProducts());
                  },
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Retry'),
                ),
              ],
            ),
          );
        } else if (state is ProductSuceess) {
          return GridView.builder(
            padding: const EdgeInsets.all(AppSizes.pagePadding),
            itemCount: state.products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.64,
            ),
            // Builds one card for each product.
            itemBuilder: (context, index) {
              final product = state.products[index];

              return ProductCard(product: product);
            },
          );
        }

        return const SizedBox();
      },
    );
  }
}


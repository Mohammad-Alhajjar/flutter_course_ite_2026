import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/resources/app_colors.dart';
import '../core/resources/app_sizes.dart';
import '../providers/product_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/product_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  /// Builds the product list with loading, error, and empty states.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, child) {
          if (productProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (productProvider.errorMessage.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.cloud_off_rounded,
                    size: 56,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(height: 12),
                  Text(productProvider.errorMessage),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () {
                      productProvider.getAllProducts();
                    },
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (productProvider.products.isEmpty) {
            return const EmptyHomePage(
              icon: Icons.inventory_2_outlined,
              message: 'No Products Found',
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
            itemCount: productProvider.products.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              // [index]: returns the item at that position in the list.
              final product = productProvider.products[index];
              return ProductCard(product: product);
            },
          );
        },
      ),
    );
  }
}

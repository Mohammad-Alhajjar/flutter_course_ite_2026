import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../core/constants/app_assets.dart';
import '../core/i18n/local_keys.dart';
import '../core/resources/app_sizes.dart';
import '../models/product_model.dart';

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final rating = product.rating;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          LocalKeys.productDetails,
          style: theme.textTheme.headlineMedium,
        ).tr(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.spacingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: AppSizes.largeImageHeight,
                padding: const EdgeInsets.all(AppSizes.spacingM),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppSizes.radiusM),
                ),
                child: product.image == null
                    ? Image.asset(AppAssets.productPlaceholder)
                    : Image.network(
                        product.image!,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => Image.asset(
                          AppAssets.productPlaceholder,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: AppSizes.spacingL),
            Text(
              product.title ?? Text(LocalKeys.unknownProduct).tr().data ?? '',
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: AppSizes.spacingS),
            if (product.price != null)
              Text(
                "\$${product.price!.toStringAsFixed(AppSizes.priceFractionDigits)}",
                style: theme.textTheme.titleLarge?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            if (product.category != null) ...[
              const SizedBox(height: AppSizes.spacingS),
              Chip(
                label: Text(product.category!),
                backgroundColor: colorScheme.primaryContainer,
                labelStyle: TextStyle(color: colorScheme.onPrimaryContainer),
              ),
            ],
            if (rating != null) ...[
              const SizedBox(height: AppSizes.spacingM),
              Row(
                children: [
                  Icon(Icons.star, color: colorScheme.primary),
                  const SizedBox(width: AppSizes.spacingXS),
                  Text(
                    rating.rate == null ? "-" : "${rating.rate}",
                    style: theme.textTheme.titleSmall,
                  ),
                  if (rating.count != null) ...[
                    const SizedBox(width: AppSizes.spacingS),
                    Text(
                      "(${rating.count} ${Text(LocalKeys.reviews).tr().data ?? ''})",
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ],
              ),
            ],
            if (product.description != null) ...[
              const SizedBox(height: AppSizes.spacingL),
              Text(
                LocalKeys.description,
                style: theme.textTheme.titleMedium,
              ).tr(),
              const SizedBox(height: AppSizes.spacingS),
              Text(product.description!, style: theme.textTheme.bodyMedium),
            ],
          ],
        ),
      ),
    );
  }
}

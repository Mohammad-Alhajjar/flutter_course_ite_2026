import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../core/i18n/local_keys.dart';
import '../core/resources/app_colors.dart';
import '../core/resources/app_sizes.dart';
import '../models/product_model.dart';
import '../widgets/product_info_row.dart';

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final mutedColor = isDark
        ? AppColors.borderDarkColor
        : AppColors.greyShade100Color;
    final priceText = product.price != null
        ? "\$${product.price!.toStringAsFixed(2)}"
        : LocalKeys.emptyValue.tr();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          product.title ?? LocalKeys.productDetails.tr(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SingleChildScrollView(
        padding: AppSizes.paddingAll16,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              clipBehavior: Clip.antiAlias,
              child: Container(
                height: AppSizes.detailsImageHeight,
                width: double.infinity,
                color: mutedColor,
                padding: AppSizes.paddingAll16,
                child: Image.network(
                  product.thumbnail ?? '',
                  fit: BoxFit.contain,
                  errorBuilder: (context, _, _) {
                    return Icon(
                      Icons.image_not_supported_rounded,
                      size: AppSizes.warningIconSize,
                      color: theme.textTheme.bodyMedium?.color,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: AppSizes.space20),
            Text(
              product.title ?? LocalKeys.unknownProduct.tr(),
              style: theme.textTheme.headlineLarge,
            ),
            const SizedBox(height: AppSizes.space8),
            Text(
              product.description ?? LocalKeys.noDescription.tr(),
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSizes.space16),
            Text(
              priceText,
              style: theme.textTheme.titleLarge?.copyWith(
                color: isDark ? AppColors.priceDarkColor : AppColors.priceColor,
              ),
            ),
            const SizedBox(height: AppSizes.space20),
            Card(
              child: Padding(
                padding: AppSizes.paddingAll16,
                child: Column(
                  children: [
                    ProductInfoRow(
                      label: LocalKeys.brand.tr(),
                      value: product.brand,
                    ),
                    const Divider(),
                    ProductInfoRow(
                      label: LocalKeys.category.tr(),
                      value: product.category,
                    ),
                    const Divider(),
                    ProductInfoRow(
                      label: LocalKeys.rating.tr(),
                      value: product.rating?.toString(),
                    ),
                    const Divider(),
                    ProductInfoRow(
                      label: LocalKeys.stock.tr(),
                      value: product.stock?.toString(),
                    ),
                    const Divider(),
                    ProductInfoRow(
                      label: LocalKeys.discount.tr(),
                      value: product.discountPercentage != null
                          ? "${product.discountPercentage!.toStringAsFixed(1)}%"
                          : null,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.space16),
          ],
        ),
      ),
    );
  }
}

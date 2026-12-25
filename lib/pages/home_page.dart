import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_assets.dart';
import '../core/i18n/local_keys.dart';
import '../core/resources/app_colors.dart';
import '../core/resources/app_sizes.dart';
import '../providers/product_provider.dart';
import 'product_details_page.dart';
import 'settings_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.abc),
      ),
      appBar: AppBar(
        title: Text(LocalKeys.products.tr()),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: AppSizes.space8),
            child: IconButton.filledTonal(
              icon: const Icon(Icons.settings_rounded),
              tooltip: LocalKeys.settings.tr(),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsPage()),
                );
              },
            ),
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, _) {
          if (productProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (productProvider.errorMessage.isNotEmpty) {
            return Center(
              child: Padding(
                padding: AppSizes.paddingAll24,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.cloud_off_rounded,
                      size: AppSizes.warningIconSize,
                      color: AppColors.failureColor,
                    ),
                    const SizedBox(height: AppSizes.space16),
                    Text(
                      productProvider.errorMessage,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: AppSizes.space20),
                    FilledButton.icon(
                      onPressed: () {
                        context.read<ProductProvider>().getAllProducts();
                      },
                      icon: const Icon(Icons.refresh_rounded),
                      label: Text(LocalKeys.retry.tr()),
                    ),
                  ],
                ),
              ),
            );
          }
          if (productProvider.products.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppAssets.emptyProducts,
                    height: AppSizes.emptyImageHeight,
                  ),
                  const SizedBox(height: AppSizes.space16),
                  Text(
                    LocalKeys.noProductsFound.tr(),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () => context.read<ProductProvider>().getAllProducts(),
            child: ListView.separated(
              padding: AppSizes.paddingPage,
              itemCount: productProvider.products.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(height: AppSizes.space12),
              itemBuilder: (context, index) {
                final product = productProvider.products[index];
                final priceText = product.price != null
                    ? "\$${product.price!.toStringAsFixed(2)}"
                    : LocalKeys.emptyValue.tr();
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ProductDetailsPage(product: product),
                        ),
                      );
                    },
                    child: Padding(
                      padding: AppSizes.paddingAll12,
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(
                              AppSizes.radius12,
                            ),
                            child: Image.network(
                              product.thumbnail ?? '',
                              width: AppSizes.thumbnailWidth,
                              height: AppSizes.thumbnailHeight,
                              fit: BoxFit.cover,
                              errorBuilder: (context, _, _) {
                                return Container(
                                  width: AppSizes.thumbnailWidth,
                                  height: AppSizes.thumbnailHeight,
                                  color: isDark
                                      ? AppColors.borderDarkColor
                                      : AppColors.greyShade100Color,
                                  child: const Icon(Icons.image_not_supported),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: AppSizes.space12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.title ??
                                      LocalKeys.unknownProduct.tr(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                const SizedBox(height: AppSizes.space4),
                                Text(
                                  product.description ?? "",
                                  maxLines: AppSizes.maxLines2,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(height: AppSizes.space8),
                                Text(
                                  priceText,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(
                                        color: isDark
                                            ? AppColors.priceDarkColor
                                            : AppColors.priceColor,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppSizes.space8),
                          Icon(
                            Icons.chevron_right_rounded,
                            color: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.color,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

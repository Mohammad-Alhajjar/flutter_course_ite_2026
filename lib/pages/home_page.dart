import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/product_bloc/product_bloc.dart';
import '../core/constants/app_assets.dart';
import '../core/i18n/local_keys.dart';
import '../core/resources/app_sizes.dart';
import '../models/product_model.dart';
import 'product_details_page.dart';
import 'settings_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductBloc()..add(GetProductsEvent()),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              title: Text(
                LocalKeys.homePage,
                style: Theme.of(context).textTheme.headlineMedium,
              ).tr(),
              actions: [
                IconButton(
                  tooltip: Text(LocalKeys.settings).tr().data ?? '',
                  icon: const Icon(Icons.settings),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SettingsPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
            body: BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                if (state is ProductSuccess) {
                  if (state.products.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            AppAssets.emptyProducts,
                            height: AppSizes.smallImageHeight,
                          ),
                          const SizedBox(height: AppSizes.spacingM),
                          Text(
                            LocalKeys.emptyDataMessage,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ).tr(),
                        ],
                      ),
                    );
                  } else {
                    return ListView.separated(
                      padding: const EdgeInsets.all(AppSizes.spacingM),
                      itemCount: state.products.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: AppSizes.spacingS),
                      itemBuilder: (context, index) {
                        return _ProductItem(product: state.products[index]);
                      },
                    );
                  }
                } else if (state is ProductFailure) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSizes.spacingXL),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            AppAssets.errorProducts,
                            height: AppSizes.smallImageHeight,
                          ),
                          const SizedBox(height: AppSizes.spacingM),
                          Text(
                            state.failureMessage,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ).tr(),
                          const SizedBox(height: AppSizes.spacingM),
                          ElevatedButton(
                            onPressed: () {
                              context.read<ProductBloc>().add(
                                GetProductsEvent(),
                              );
                            },
                            child: Text(LocalKeys.retry).tr(),
                          ),
                        ],
                      ),
                    ),
                  );
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            ),
          );
        },
      ),
    );
  }
}

class _ProductItem extends StatelessWidget {
  const _ProductItem({required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailsPage(product: product),
            ),
          );
        },
        leading: SizedBox(
          width: AppSizes.productImageSize,
          height: AppSizes.productImageSize,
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
        title: Text(
          product.title ?? Text(LocalKeys.unknownProduct).tr().data ?? '',
          maxLines: AppSizes.maxTitleLines,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(product.category ?? ""),
        trailing: Text(
          product.price == null
              ? ""
              : "\$${product.price!.toStringAsFixed(AppSizes.priceFractionDigits)}",
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

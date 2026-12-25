import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_example/providers/product_provider.dart';

class ProductsPageWithConsumer extends StatelessWidget {
  const ProductsPageWithConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Consumer<ProductProvider>(
          builder: (context, productProvider, _) {
            if (productProvider.isLoading) {
              return CircularProgressIndicator();
            } else if (productProvider.errorMessage.isNotEmpty) {
              return Text(productProvider.errorMessage);
            } else {
              return ListView.builder(
                itemCount: productProvider.products.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Image.network(
                      productProvider.products[index].thumbnail!,
                      errorBuilder: (context, _, _) {
                        return Icon(Icons.warning);
                      },
                    ),
                    title: Text(productProvider.products[index].title!),
                    subtitle: Text(
                      productProvider.products[index].description!,
                    ),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}

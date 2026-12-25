import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_example/pages/products_page_with_consumer.dart';
import 'package:provider_example/providers/product_provider.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  @override
  void initState() {
    // context.read<ProductProvider>().getAllProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // context.read<ProductProvider>().getAllProducts();
    ProductProvider productProvider = context.watch<ProductProvider>();
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProductsPageWithConsumer()),
          );
        },
      ),
      body: Center(
        child: productProvider.isLoading
            ? CircularProgressIndicator()
            : productProvider.errorMessage.isNotEmpty
            ? Text(productProvider.errorMessage)
            : ListView.builder(
                itemCount: context.watch<ProductProvider>().products.length,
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
              ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_example/providers/product_provider.dart';

import 'pages/products_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProductProvider()..getAllProducts(),
      child: MaterialApp(home: ProductsPage()),
    );
  }
}

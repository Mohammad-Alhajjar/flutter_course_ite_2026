import 'package:flutter/material.dart';
import 'package:rest_api_session_1/pages/products_pages.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ProductsPage());
  }
}

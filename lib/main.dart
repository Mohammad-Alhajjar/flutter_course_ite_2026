import 'package:flutter/material.dart';
import 'package:rest_api_final/pages/cats_page.dart';
import 'package:rest_api_final/pages/main_nav_bar_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MainNavBarPage());
  }
}

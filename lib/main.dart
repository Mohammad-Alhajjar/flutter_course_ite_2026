import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'pages/main_page.dart';
import 'providers/cart_provider.dart';
import 'providers/product_provider.dart';
import 'providers/favorite_provider.dart';

late SharedPreferences storage;

/// Starts the app, loads local storage, and registers the providers.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  storage = await SharedPreferences.getInstance();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  /// Builds the app with the shared theme and the main page as home.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ProductProvider()..getAllProducts(),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoriteProvider()..getFavoriteProduct(),
        ),
        ChangeNotifierProvider(create: (_) => CartProvider()..loadCartItems()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const MainPage(),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'blocs/cart_bloc/cart_bloc.dart';
import 'blocs/favorite_bloc/favorite_bloc.dart';
import 'blocs/product_bloc/product_bloc.dart';
import 'services/product_service.dart';
import 'pages/main_page.dart';

/// Holds the local storage for cart items and favorite products.
late SharedPreferences stoarge;

/// Prepares local storage, then starts the app.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  stoarge = await SharedPreferences.getInstance();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  /// Builds the app, provides the blocs and sets the app theme.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              ProductBloc(productService: ProductService())
                ..add(GetAllProducts()),
        ),

        BlocProvider(
          create: (_) => FavoriteBloc()..add(LoadFavoriteProducts()),
        ),

        BlocProvider(create: (_) => CartBloc()..add(LoadCartItems())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const MainPage(),
      ),
    );
  }
}

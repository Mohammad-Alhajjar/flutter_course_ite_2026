import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/cart_bloc/cart_bloc.dart';
import '../blocs/favorite_bloc/favorite_bloc.dart';
import '../core/resources/app_colors.dart';
import 'home_page.dart';
import 'favorite_page.dart';
import 'cart_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;

  final List<Widget> pages = const [HomePage(), FavoritePage(), CartPage()];

  final List<String> titles = const ['Discover', 'Favorites', 'My Cart'];

  /// Builds the scaffold with the pages, the app bar and the badges.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titles[currentIndex])),
      body: IndexedStack(index: currentIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        // Changes the visible page to the selected tab.
        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BlocBuilder<FavoriteBloc, FavoriteState>(
            builder: (context, state) {
              final favoriteCount = state is FavoriteLoaded
                  ? state.favoriteProducts.length
                  : 0;
              return NavigationDestination(
                icon: Badge.count(
                  count: favoriteCount,
                  isLabelVisible: favoriteCount > 0,
                  backgroundColor: AppColors.favorite,
                  child: const Icon(Icons.favorite_border_rounded),
                ),
                selectedIcon: Badge.count(
                  count: favoriteCount,
                  isLabelVisible: favoriteCount > 0,
                  backgroundColor: AppColors.favorite,
                  child: const Icon(Icons.favorite_rounded),
                ),
                label: 'Favorites',
              );
            },
          ),
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              final cartCount = state is CartLoaded ? state.totalQuantity : 0;
              return NavigationDestination(
                icon: Badge.count(
                  count: cartCount,
                  isLabelVisible: cartCount > 0,
                  backgroundColor: AppColors.primary,
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
                selectedIcon: Badge.count(
                  count: cartCount,
                  isLabelVisible: cartCount > 0,
                  backgroundColor: AppColors.primary,
                  child: const Icon(Icons.shopping_cart_rounded),
                ),
                label: 'Cart',
              );
            },
          ),
        ],
      ),
    );
  }
}

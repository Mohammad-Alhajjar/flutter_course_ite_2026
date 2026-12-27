import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/resources/app_colors.dart';
import '../providers/cart_provider.dart';
import '../providers/favorite_provider.dart';
import 'cart_page.dart';
import 'favorite_page.dart';
import 'home_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  /// Creates the state for the main page.
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  final List<Widget> pages = const [HomePage(), FavoritePage(), CartPage()];

  /// Builds the tab pages and the bottom bar with favorite and cart badges.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: Consumer2<FavoriteProvider, CartProvider>(
        builder: (context, favoriteProvider, cartProvider, child) {
          // length: returns the number of items in the list.
          final favoriteCount = favoriteProvider.favoriteProducts.length;
          final cartCount = cartProvider.totalQuantity;

          return NavigationBar(
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: favoriteCount > 0,
                  backgroundColor: AppColors.favorite,
                  label: Text('$favoriteCount'),
                  child: const Icon(Icons.favorite_border_rounded),
                ),
                selectedIcon: Badge(
                  isLabelVisible: favoriteCount > 0,
                  backgroundColor: AppColors.favorite,
                  label: Text('$favoriteCount'),
                  child: const Icon(Icons.favorite_rounded),
                ),
                label: 'Favorites',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: cartCount > 0,
                  backgroundColor: AppColors.inCart,
                  label: Text('$cartCount'),
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
                selectedIcon: Badge(
                  isLabelVisible: cartCount > 0,
                  backgroundColor: AppColors.inCart,
                  label: Text('$cartCount'),
                  child: const Icon(Icons.shopping_cart_rounded),
                ),
                label: 'Cart',
              ),
            ],
          );
        },
      ),
    );
  }
}

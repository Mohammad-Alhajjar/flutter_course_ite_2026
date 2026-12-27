import 'dart:convert';

import 'package:flutter/material.dart';

import '../core/constants/app_keys.dart';
import '../main.dart';
import '../models/product_model.dart';

class FavoriteProvider extends ChangeNotifier {
  List<ProductModel> favoriteProducts = [];

  /// Loads the saved favorite products from local storage and updates the UI.
  Future<void> getFavoriteProduct() async {

    final products = storage.getStringList(AppKeys.favorites) ?? [];

    // List.generate(): creates a new list of length products.length.
    // The callback runs for each index and returns one ProductModel.
    // jsonDecode(): turns JSON text into a Map.

    // Json = "{"id" : 1, "name" : " MHD"}" ===> Map ===> {"id" : 1, "name" : " MHD"}

    favoriteProducts = List.generate(
      products.length,
      (index) => ProductModel.fromMap(
        jsonDecode(products[index]) as Map<String, dynamic>,
      ),
    );

    notifyListeners();
  }

  /// Adds a product to favorites, or removes it if it is already a favorite.
  Future<void> toggleFavorite({required ProductModel product}) async {

    // any(): returns true if at least one product matches.
    // It returns false when no product matches.

    bool isCurrentlyFavorite = favoriteProducts.any((element) {
      return element.id == product.id;
    });

    if (isCurrentlyFavorite) {
      // where(): returns a new list with only the products that match.
      // toList(): turns that result into a List.
      favoriteProducts = favoriteProducts.where((element) {
        return element.id != product.id;
      }).toList();
    } else {
      // [...] copies the old list and adds the new product to it.
      favoriteProducts = [...favoriteProducts, product];
    }

    // List.generate(): creates a new list.
    // favoriteProducts.length is the list length (number of items).
    // The callback builds the item for each index.
    // It returns a List<String> with one JSON text for each product.
    List<String> products = List.generate(
      favoriteProducts.length,
      (index) => jsonEncode(favoriteProducts[index].toMap()),
    );

    await storage.setStringList(AppKeys.favorites, products);

    notifyListeners();
  }

  /// Returns true if the product is in the favorites list.
  bool isProductFavorite(ProductModel product) {
    // any(): returns true if at least one product matches.
    // It returns false when no product matches.
    return favoriteProducts.any((element) {
      return element.id == product.id;
    });
  }
}

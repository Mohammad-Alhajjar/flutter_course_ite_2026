import 'dart:convert';

import 'package:flutter/material.dart';

import '../models/cart_model.dart';
import '../core/constants/app_keys.dart';
import '../main.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {
  List<CartModel> cartItems = [];

  /// Loads the saved cart items from local storage and updates the UI.
  Future<void> loadCartItems() async {
    
    final data = storage.getStringList(AppKeys.cartItems) ?? [];

    // List.generate(): creates a new list of length data.length.
    // The callback runs for each index and returns one CartModel.
    cartItems = List.generate(
      data.length,
      (index) => CartModel.fromMap(
        // jsonDecode(): turns JSON text into a Map.
        jsonDecode(data[index]) as Map<String, dynamic>,
      ),
    );

    notifyListeners();
  }

  /// Adds a product to the cart, or increases its quantity if it is there.
  Future<void> addToCart({required ProductModel product}) async {
    // indexWhere(): returns the index of the first item that matches.
    // It returns -1 when no item matches.
    final existingItemIndex = cartItems.indexWhere(
      (element) => element.product.id == product.id,
    );

    // A value that is not -1 means the product is already in the cart.
    if (existingItemIndex != -1) {
      cartItems[existingItemIndex].quantity += 1;
    } else {
      cartItems.add(CartModel(product: product, quantity: 1));
    }

    await saveCartItems();

    notifyListeners();
  }

  /// Removes a product from the cart by its id.
  Future<void> removeFromCart({required int itemId}) async {
    // removeWhere(): deletes every item that matches.
    // It returns nothing (void) and changes the list in place.
    cartItems.removeWhere((element) => element.product.id == itemId);

    await saveCartItems();

    notifyListeners();
  }

  /// Sets a new quantity for a product, and removes it if the quantity is 0.
  Future<void> updateQuantity({
    required int productId,
    required int newQuantity,
  }) async {
    if (newQuantity <= 0) {
      // removeWhere(): deletes every item that matches.
      // It returns nothing (void).
      cartItems.removeWhere((element) => element.product.id == productId);
    } else {
      // indexWhere(): returns the index of the first item that matches.
      // It returns -1 when no item matches.
      final itemIndex = cartItems.indexWhere(
        (element) => element.product.id == productId,
      );

      // A value that is not -1 means the product is in the cart.
      if (itemIndex != -1) {
        cartItems[itemIndex].quantity = newQuantity;
      }
    }

    await saveCartItems();

    notifyListeners();
  }

  /// Saves the current cart items to local storage.
  Future<void> saveCartItems() async {
    // List.generate(): creates a new list of length cartItems.length.
    // The callback changes each cart item into JSON text for its index.
    final data = List.generate(
      cartItems.length,
      // jsonEncode(): turns a Map into JSON text.
      (index) => jsonEncode(cartItems[index].toMap()),
    );

    await storage.setStringList(AppKeys.cartItems, data);
  }

  /// Returns true if the product is in the cart.
  bool isProductInCart(int productId) {
    // any(): returns true if at least one item matches.
    // It returns false when no item matches.
    return cartItems.any((element) => element.product.id == productId);
  }

  /// Returns the quantity of a product in the cart, or 0 if it is not there.
  int getProductQuantity(int productId) {
    // indexWhere(): returns the index of the first item that matches.
    // It returns -1 when no item matches.
    final itemIndex = cartItems.indexWhere(
      (element) => element.product.id == productId,
    );

    if (itemIndex == -1) {
      return 0;
    } else {
      return cartItems[itemIndex].quantity;
    }
  }

  /// Returns the total price of all cart items.
  double get totalPrice {
    double total = 0;

    // for-in: goes through every item in the list one by one.
    for (var item in cartItems) {
      total += item.product.price * item.quantity;
    }

    return total;
  }

  /// Returns the total quantity of all cart items.
  int get totalQuantity {
    int total = 0;

    // for-in: goes through every item in the list one by one.
    for (var item in cartItems) {
      total += item.quantity;
    }

    return total;
  }
}

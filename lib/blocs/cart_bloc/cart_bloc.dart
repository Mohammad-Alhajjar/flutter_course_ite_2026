import 'dart:convert';

import 'package:favorite_cart_with_bloc/core/constants/app_keys.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:favorite_cart_with_bloc/main.dart';
import 'package:favorite_cart_with_bloc/models/cart_item_model.dart';

import '../../models/product_model.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {

  /// Creates the bloc and starts in the loading state.
  CartBloc() : super(CartLoading()) {
    // Load saved cart items
    on<LoadCartItems>((event, emit) async {
      try {
        // getStringList() reads the saved texts from local storage.
        // It returns List<String>?, and ?? [] uses an empty list when it is null.
        final savedItems = stoarge.getStringList(AppKeys.cartItems) ?? [];

        // List.generate() creates a new list of CartItemModel with the same
        // length as savedItems. It returns List<CartItemModel>.
        // jsonDecode() turns one saved text back into a map.
        // Map<String, dynamic>.from() copies that map into a typed map.
        final cartItems = List.generate(
          savedItems.length,
          (index) => CartItemModel.fromMap(
            (jsonDecode(savedItems[index])),
          ),
        );

        emit(CartLoaded(cartItems: cartItems));
      } catch (e) {
        emit(CartError(message: e.toString()));
      }
    });

    // Add product to cart
    on<AddToCart>((event, emit) async {
      try {
        final currentItems = state is CartLoaded
            ? (state as CartLoaded).cartItems
            : <CartItemModel>[];

        // [...currentItems] uses the spread operator to copy the current list,
        // so the old state does not change. It returns a new List<CartItemModel>.

        // Do not write updatedItems = currentItems: that is the same list, so
        // add(), removeAt() and index changes would change the old state list too.

        // We use updatedItems to change the list first, then we save it and emit
        // it inside the new CartLoaded state.

        final updatedItems = [...currentItems];

        // indexWhere() looks for the first item with the same product id.
        // It returns the index of that item, or -1 when no item matches.
        final existingIndex = updatedItems.indexWhere(
          (item) => item.product.id == event.product.id,
        );

        if (existingIndex != -1) {
          final existingItem = updatedItems[existingIndex];

          updatedItems[existingIndex] = existingItem.copyWith(
            quantity: existingItem.quantity + 1,
          );
        } else {
          // add() puts the new item at the end of the list. It returns void.
          updatedItems.add(CartItemModel(product: event.product, quantity: 1));
        }

        // Save the changed list in local storage.
        await saveCartItems(updatedItems);

        // Send the changed list to the UI in the new CartLoaded state.
        emit(CartLoaded(cartItems: updatedItems));
      } catch (e) {
        emit(CartError(message: e.toString()));
      }
    });

    // Remove product from cart
    on<RemoveFromCart>((event, emit) async {
      try {
        final currentItems = state is CartLoaded
            ? (state as CartLoaded).cartItems
            : <CartItemModel>[];

        // where() keeps only the items that match the test.
        // It returns an Iterable, and toList() turns it into a new List.
        // updatedItems is the new list without the removed product. We save it
        // and emit it inside the new CartLoaded state.

        final updatedItems = currentItems
            .where((item) => item.product.id != event.productId)
            .toList();

        // Save the new list in local storage.
        await saveCartItems(updatedItems);

        // Send the new list to the UI in the new CartLoaded state.
        emit(CartLoaded(cartItems: updatedItems));
      } catch (e) {
        emit(CartError(message: e.toString()));
      }
    });

    // Update product quantity
    on<UpdateQuantity>((event, emit) async {
      try {
        final currentItems = state is CartLoaded
            ? (state as CartLoaded).cartItems
            : <CartItemModel>[];

        // [...currentItems] uses the spread operator to copy the current list,
        // so the old state does not change. It returns a new List<CartItemModel>.

        // Do not write updatedItems = currentItems: that is the same list, so
        // add(), removeAt() and index changes would change the old state list too.

        // We use updatedItems to change the list first, then we save it and emit
        // it inside the new CartLoaded state.

        final updatedItems = [...currentItems];

        // indexWhere() returns the index of the matching item, or -1.
        final index = updatedItems.indexWhere(
          (item) => item.product.id == event.productId,
        );

        if (index != -1) {
          if (event.newQuantity <= 0) {
            // removeAt() deletes the item at the index. It returns the item.
            updatedItems.removeAt(index);
          } else {
            updatedItems[index] = updatedItems[index].copyWith(
              quantity: event.newQuantity,
            );
          }
        }

        // Save the changed list in local storage.
        await saveCartItems(updatedItems);

        // Send the changed list to the UI in the new CartLoaded state.
        emit(CartLoaded(cartItems: updatedItems));
      } catch (e) {
        emit(CartError(message: e.toString()));
      }
    });
  }

  /// Saves the cart items in SharedPreferences as a list of text.
  Future<void> saveCartItems(List<CartItemModel> items) async {
    // List.generate() creates a list of texts, one JSON text per item.
    // It returns List<String>.
    final savedItems = List.generate(
      items.length,
      (index) => jsonEncode(items[index].toMap()),
    );

    // setStringList() saves the list in local storage. It returns Future<bool>.
    await stoarge.setStringList(AppKeys.cartItems, savedItems);
  }
}

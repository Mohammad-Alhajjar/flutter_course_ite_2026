import 'dart:convert';

import 'package:favorite_cart_with_bloc/main.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/app_keys.dart';
import '../../models/product_model.dart';

part 'favorite_event.dart';
part 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {

  /// Creates the bloc and starts in the loading state.
  FavoriteBloc() : super(FavoriteLoading()) {
    // Loads the saved favorite products from local storage.
    on<LoadFavoriteProducts>((event, emit) async {
      try {
        // getStringList() reads the saved texts from local storage.
        // It returns List<String>?, and ?? [] uses an empty list when it is null.

        // json = "map" ==> json = "{"name" : "MHD", "id" : 1}"
        final savedProducts = stoarge.getStringList(AppKeys.favorites) ?? [];

        // List.generate() creates a new list of ProductModel with the same
        // length as savedProducts. It returns List<ProductModel>.
        // jsonDecode() turns one saved text back into a map.
        // Map<String, dynamic>.from() copies that map into a typed map.
        final products = List.generate(
          savedProducts.length,
          (index) => ProductModel.fromMap(
           jsonDecode(savedProducts[index]),
          ),
        );

        emit(FavoriteLoaded(favoriteProducts: products));
      } catch (e) {
        emit(FavoriteError(message: e.toString()));
      }
    });

    // Adds the product to favorites, or removes it if it is already there.
    on<ToggleFavorite>((event, emit) async {
      try {
        
        final currentProducts = state is FavoriteLoaded
            ? (state as FavoriteLoaded).favoriteProducts
            : <ProductModel>[];

        // [...currentProducts] uses the spread operator to copy the current list,
        // so the old state does not change. It returns a new List<ProductModel>.

        // Do not write updatedProducts = currentProducts: that is the same list,
        // so add() and removeAt() would change the old state list too.

        // We use updatedProducts to change the list first, then we save it and
        // emit it inside the new FavoriteLoaded state.

        final updatedProducts = [...currentProducts];

        // indexWhere() looks for the first item with the same product id.
        // It returns the index of that item, or -1 when no item matches.
        
        final index = updatedProducts.indexWhere(
          (item) => item.id == event.product.id,
        );

        if (index != -1) {
          // removeAt() deletes the item at the index. It returns the item.
          updatedProducts.removeAt(index);
        } else {
          // add() puts the product at the end of the list. It returns void.
          updatedProducts.add(event.product);
        }

        // List.generate() creates a list of texts, one JSON text per product.
        // It returns List<String>.
        final savedProducts = List.generate(
          updatedProducts.length,
          (index) => jsonEncode(updatedProducts[index].toMap()),
        );

        // setStringList() saves the list in local storage. It returns Future<bool>.
        await stoarge.setStringList(AppKeys.favorites, savedProducts);

        // Send the changed list to the UI in the new FavoriteLoaded state.
        emit(FavoriteLoaded(favoriteProducts: updatedProducts));
      } catch (e) {
        emit(FavoriteError(message: e.toString()));
      }
    });
  }
}

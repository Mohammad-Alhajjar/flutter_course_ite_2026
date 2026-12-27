part of 'favorite_bloc.dart';

sealed class FavoriteState {
  const FavoriteState();
}

final class FavoriteInitial extends FavoriteState {}

class FavoriteLoading extends FavoriteState {}

class FavoriteLoaded extends FavoriteState {
  final List<ProductModel> favoriteProducts;

  const FavoriteLoaded({required this.favoriteProducts});

  /// Checks if the product is in the favorites list by its id.
  bool isFavorite(ProductModel product) {
    // any() returns true when at least one item matches.
    // It returns false when no item matches.
    return favoriteProducts.any((item) => item.id == product.id);
  }
}

class FavoriteError extends FavoriteState {
  final String message;

  const FavoriteError({required this.message});
}

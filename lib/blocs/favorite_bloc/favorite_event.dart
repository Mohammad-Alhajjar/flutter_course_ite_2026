part of 'favorite_bloc.dart';

sealed class FavoriteEvent {
  const FavoriteEvent();
}

class LoadFavoriteProducts extends FavoriteEvent {}

class ToggleFavorite extends FavoriteEvent {
  final ProductModel product;

  const ToggleFavorite({required this.product});
}

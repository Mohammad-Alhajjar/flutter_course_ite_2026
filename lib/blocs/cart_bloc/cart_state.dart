part of 'cart_bloc.dart';

sealed class CartState {
  const CartState();
}

final class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItemModel> cartItems;

  const CartLoaded({required this.cartItems});

  /// Returns the sum of price times quantity for all cart items.
  double get totalPrice {
    // fold() goes over all items and joins them into one value.
    // Here 0 is the start value and it returns a double: the total price.
    return cartItems.fold(
      0,
      (total, item) => total + ((item.product.price) * item.quantity),
    );
  }

  /// Returns the sum of the quantity of all cart items.
  int get totalQuantity {
    // fold() returns an int here: the sum of all quantities.
    return cartItems.fold(0, (total, item) => total + item.quantity);
  }

  /// Checks if the product is already in the cart by its id.
  bool isInCart(ProductModel product) {
    // any() returns true when at least one item matches.
    // It returns false when no item matches.
    return cartItems.any((item) => item.product.id == product.id);
  }
}

class CartError extends CartState {
  final String message;

  const CartError({required this.message});
}

part of 'cart_bloc.dart';

sealed class CartEvent {
  const CartEvent();
}

class LoadCartItems extends CartEvent {}

class AddToCart extends CartEvent {
  final ProductModel product;

  const AddToCart({required this.product});
}

class RemoveFromCart extends CartEvent {
  final int productId;

  const RemoveFromCart({required this.productId});
}

class UpdateQuantity extends CartEvent {
  final int productId;
  final int newQuantity;

  const UpdateQuantity({required this.productId, required this.newQuantity});
}

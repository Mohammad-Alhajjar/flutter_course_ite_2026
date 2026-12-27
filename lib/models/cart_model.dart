import 'product_model.dart';

class CartModel {
  final ProductModel product;
  int quantity;

  CartModel({
    required this.product,
    required this.quantity,
  });

  /// Converts the cart item to a map for storage.
  Map<String, dynamic> toMap() {
    // Returns a new Map with two keys: 'product' and 'quantity'.
    // product.toMap() puts a nested Map inside this Map.
    return {
      'product': product.toMap(),
      'quantity': quantity,
    };
  }

  /// Creates a cart item from saved map data.
  factory CartModel.fromMap(Map<String, dynamic> map) {
    // map['product'] returns the value stored under the 'product' key.
    return CartModel(
      product: ProductModel.fromMap(
        map['product'] as Map<String, dynamic>,
      ),
      quantity: map['quantity'],
    );
  }
}

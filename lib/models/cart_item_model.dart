import 'product_model.dart';

class CartItemModel {
  final ProductModel product;
  final int quantity;

  CartItemModel({required this.product, required this.quantity});

  /// Returns a new cart item, with the given fields changed.
  CartItemModel copyWith({ProductModel? product, int? quantity}) {
    return CartItemModel(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  /// Converts the cart item to a map for storage.
  Map<String, dynamic> toMap() {
    return {'product': product.toMap(), 'quantity': quantity};
  }

  /// Creates a cart item from a map, for example from storage data.
  factory CartItemModel.fromMap(Map<String, dynamic> map) {
    return CartItemModel(
      // Map.from() copies the nested map into a typed map. It returns a Map.
      product: ProductModel.fromMap(Map<String, dynamic>.from(map['product'])),
      // map['quantity'] reads the value stored under the key 'quantity'.
      quantity: map['quantity'] as int,
    );
  }
}

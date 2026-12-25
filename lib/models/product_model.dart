// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ProductModel {
  final int? id;
  final String? title;
  final String? description;
  final String? thumbnail;
  final double? price;
  final double? rating;
  final String? brand;
  final String? category;
  final int? stock;
  final double? discountPercentage;

  ProductModel({
    this.id,
    this.title,
    this.description,
    this.thumbnail,
    this.price,
    this.rating,
    this.brand,
    this.category,
    this.stock,
    this.discountPercentage,
  });

  ProductModel copyWith({
    int? id,
    String? title,
    String? description,
    String? thumbnail,
    double? price,
    double? rating,
    String? brand,
    String? category,
    int? stock,
    double? discountPercentage,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      thumbnail: thumbnail ?? this.thumbnail,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      brand: brand ?? this.brand,
      category: category ?? this.category,
      stock: stock ?? this.stock,
      discountPercentage: discountPercentage ?? this.discountPercentage,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'description': description,
      'thumbnail': thumbnail,
      'price': price,
      'rating': rating,
      'brand': brand,
      'category': category,
      'stock': stock,
      'discountPercentage': discountPercentage,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] != null ? map['id'] as int : null,
      title: map['title'] != null ? map['title'] as String : null,
      description: map['description'] != null
          ? map['description'] as String
          : null,
      thumbnail: map['thumbnail'] != null ? map['thumbnail'] as String : null,
      price: map['price'] != null ? (map['price'] as num).toDouble() : null,
      rating: map['rating'] != null ? (map['rating'] as num).toDouble() : null,
      brand: map['brand'] != null ? map['brand'] as String : null,
      category: map['category'] != null
          ? map['category'] as String
          : null,
      stock: map['stock'] != null ? map['stock'] as int : null,
      discountPercentage: map['discountPercentage'] != null
          ? (map['discountPercentage'] as num).toDouble()
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ProductModel.fromJson(String source) =>
      ProductModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ProductModel(id: $id, title: $title, description: $description, '
        'thumbnail: $thumbnail, price: $price, rating: $rating, '
        'brand: $brand, category: $category, stock: $stock, '
        'discountPercentage: $discountPercentage)';
  }
}

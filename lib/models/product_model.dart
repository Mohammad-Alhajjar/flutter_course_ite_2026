import 'dart:convert';

class ProductModel {
  final int? id;
  final String? title;
  final double? price;
  final String? description;
  final String? category;
  final String? image;
  final ProductRating? rating;

  ProductModel({
    this.id,
    this.title,
    this.price,
    this.description,
    this.category,
    this.image,
    this.rating,
  });

  ProductModel copyWith({
    int? id,
    String? title,
    double? price,
    String? description,
    String? category,
    String? image,
    ProductRating? rating,
  }) => ProductModel(
    id: id ?? this.id,
    title: title ?? this.title,
    price: price ?? this.price,
    description: description ?? this.description,
    category: category ?? this.category,
    image: image ?? this.image,
    rating: rating ?? this.rating,
  );

  factory ProductModel.fromJson(String str) =>
      ProductModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ProductModel.fromMap(Map<String, dynamic> json) => ProductModel(
    id: json["id"] as int?,
    title: json["title"] as String?,
    price: (json["price"] as num?)?.toDouble(),
    description: json["description"] as String?,
    category: json["category"] as String?,
    image: json["image"] as String?,
    rating: json["rating"] == null
        ? null
        : ProductRating.fromMap(json["rating"] as Map<String, dynamic>),
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "title": title,
    "price": price,
    "description": description,
    "category": category,
    "image": image,
    "rating": rating?.toMap(),
  };
}

class ProductRating {
  final double? rate;
  final int? count;

  ProductRating({this.rate, this.count});

  ProductRating copyWith({double? rate, int? count}) =>
      ProductRating(rate: rate ?? this.rate, count: count ?? this.count);

  factory ProductRating.fromJson(String str) =>
      ProductRating.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ProductRating.fromMap(Map<String, dynamic> json) => ProductRating(
    rate: (json["rate"] as num?)?.toDouble(),
    count: json["count"] as int?,
  );

  Map<String, dynamic> toMap() => {"rate": rate, "count": count};
}

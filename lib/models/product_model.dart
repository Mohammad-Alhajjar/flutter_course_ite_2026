class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final double rating;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  /// Creates a product from a map, for example API or storage data.
  /// The map is the input, and it returns a ProductModel.
  factory ProductModel.fromMap(Map<String, dynamic> map) {
    // map['key'] returns the value stored under that key.
    // map['rating'] is a nested Map, so ['rate'] reads its value.
    // (map['price'] as num).toDouble() returns a double value.
    return ProductModel(
      id: map['id'],
      title: map['title'],
      price: (map['price'] as num).toDouble(),
      description: map['description'],
      category: map['category'],
      image: map['image'],
      rating: (map['rating']['rate'] as num).toDouble(),
    );
  }

  /// Converts the product to a map for storage or API use.
  Map<String, dynamic> toMap() {
    // Returns a new Map that holds all product fields.
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'image': image,
      'rating': {'rate': rating},
    };
  }
}

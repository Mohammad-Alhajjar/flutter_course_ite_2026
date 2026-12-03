class ReviewModel {
  final int id;
  final String username;
  final int rating;
  final String reviewBody;

  ReviewModel({
    required this.id,
    required this.username,
    required this.rating,
    required this.reviewBody,
  });

  ReviewModel copyWith({
    int? id,
    String? username,
    int? rating,
    String? reviewBody,
  }) => ReviewModel(
    id: id ?? this.id,
    username: username ?? this.username,
    rating: rating ?? this.rating,
    reviewBody: reviewBody ?? this.reviewBody,
  );

  factory ReviewModel.fromMap(Map<String, dynamic> json) => ReviewModel(
    id: json["id"],
    username: json["username"],
    rating: json["rating"],
    reviewBody: json["review_body"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "username": username,
    "rating": rating,
    "review_body": reviewBody,
  };
}

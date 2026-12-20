import 'book_category.dart';

/// Domain entity representing a book in the BookNest catalog.
class Book {
  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.isbn,
    required this.category,
    required this.coverAsset,
    required this.rating,
    required this.reviewsCount,
    required this.borrowingFee,
    required this.loanPeriodDays,
    required this.availableCopies,
    this.isFeatured = false,
    this.isPopular = false,
    this.isNewArrival = false,
    this.isRecommended = false,
    this.isFavorite = false,
    this.description = '',
  });

  final String id;
  final String title;
  final String author;
  final String isbn;
  final BookCategory category;
  final String coverAsset;
  final double rating;
  final int reviewsCount;
  final double borrowingFee;
  final int loanPeriodDays;
  final int availableCopies;
  final bool isFeatured;
  final bool isPopular;
  final bool isNewArrival;
  final bool isRecommended;
  final bool isFavorite;
  final String description;

  bool get isAvailable => availableCopies > 0;

  Book copyWith({int? availableCopies, bool? isFavorite}) {
    return Book(
      id: id,
      title: title,
      author: author,
      isbn: isbn,
      category: category,
      coverAsset: coverAsset,
      rating: rating,
      reviewsCount: reviewsCount,
      borrowingFee: borrowingFee,
      loanPeriodDays: loanPeriodDays,
      availableCopies: availableCopies ?? this.availableCopies,
      isFeatured: isFeatured,
      isPopular: isPopular,
      isNewArrival: isNewArrival,
      isRecommended: isRecommended,
      isFavorite: isFavorite ?? this.isFavorite,
      description: description,
    );
  }
}

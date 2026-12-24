/// Number of book titles that belong to one category.
class CategoryShare {
  const CategoryShare({
    required this.name,
    required this.bookCount,
    this.isOther = false,
  });

  /// Category name as stored in Firestore. Empty for the "Other" bucket.
  final String name;

  final int bookCount;

  /// True when this bucket groups the smaller categories.
  final bool isOther;
}

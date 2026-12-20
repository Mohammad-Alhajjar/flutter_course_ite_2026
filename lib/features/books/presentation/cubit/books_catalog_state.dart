import '../../../books/domain/entities/book.dart';
import '../../../books/domain/entities/book_category.dart';
import '../../../books/domain/repositories/books_repository.dart';

sealed class BooksCatalogState {
  const BooksCatalogState();
}

final class BooksCatalogLoading extends BooksCatalogState {
  const BooksCatalogLoading();
}

final class BooksCatalogLoaded extends BooksCatalogState {
  const BooksCatalogLoaded({
    required this.books,
    required this.selectedCategory,
    required this.query,
    required this.sortOption,
    required this.isGridView,
  });

  final List<Book> books;
  final BookCategory? selectedCategory;
  final String query;
  final BookSortOption sortOption;
  final bool isGridView;
}

final class BooksCatalogEmpty extends BooksCatalogState {
  const BooksCatalogEmpty({
    required this.selectedCategory,
    required this.query,
    required this.sortOption,
    required this.isGridView,
  });

  final BookCategory? selectedCategory;
  final String query;
  final BookSortOption sortOption;
  final bool isGridView;
}

final class BooksCatalogFailure extends BooksCatalogState {
  const BooksCatalogFailure();
}

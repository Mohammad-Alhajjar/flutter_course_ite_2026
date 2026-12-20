import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/book_category.dart';
import '../../domain/repositories/books_repository.dart';
import 'books_catalog_state.dart';

/// Manages book catalog browsing, search, category filter, sorting, and favorites.
class BooksCatalogCubit extends Cubit<BooksCatalogState> {
  BooksCatalogCubit(this._repository) : super(const BooksCatalogLoading());

  final BooksRepository _repository;

  BookCategory? _selectedCategory;
  String _query = '';
  BookSortOption _sortOption = BookSortOption.highestRated;
  bool _isGridView = true;

  Future<void> loadBooks({
    BookCategory? category,
    bool updateCategory = false,
  }) async {
    if (updateCategory) {
      _selectedCategory = category;
    }
    emit(const BooksCatalogLoading());
    try {
      final books = await _repository.getBooks(
        category: _selectedCategory,
        query: _query,
        sortOption: _sortOption,
      );
      if (books.isEmpty) {
        emit(
          BooksCatalogEmpty(
            selectedCategory: _selectedCategory,
            query: _query,
            sortOption: _sortOption,
            isGridView: _isGridView,
          ),
        );
      } else {
        emit(
          BooksCatalogLoaded(
            books: books,
            selectedCategory: _selectedCategory,
            query: _query,
            sortOption: _sortOption,
            isGridView: _isGridView,
          ),
        );
      }
    } catch (_) {
      emit(const BooksCatalogFailure());
    }
  }

  Future<void> updateQuery(String query) async {
    _query = query;
    await loadBooks();
  }

  Future<void> updateSort(BookSortOption option) async {
    _sortOption = option;
    await loadBooks();
  }

  void toggleViewMode() {
    _isGridView = !_isGridView;
    final current = state;
    if (current is BooksCatalogLoaded) {
      emit(
        BooksCatalogLoaded(
          books: current.books,
          selectedCategory: _selectedCategory,
          query: _query,
          sortOption: _sortOption,
          isGridView: _isGridView,
        ),
      );
    }
  }

  Future<void> clearFilters() async {
    _selectedCategory = null;
    _query = '';
    _sortOption = BookSortOption.highestRated;
    await loadBooks();
  }

  Future<void> toggleFavorite(String bookId) async {
    try {
      await _repository.toggleFavorite(bookId);
      await loadBooks();
    } catch (_) {
      emit(const BooksCatalogFailure());
    }
  }
}

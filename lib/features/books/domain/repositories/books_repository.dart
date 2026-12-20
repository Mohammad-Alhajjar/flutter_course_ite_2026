import '../../../borrowing/domain/entities/borrowing_record.dart';
import '../entities/book.dart';
import '../entities/book_category.dart';

enum BookSortOption { highestRated, availableOnly, lowestFee }

/// Repository contract for catalog browsing, favorites, and borrowing actions.
abstract interface class BooksRepository {
  Future<List<Book>> getBooks({
    BookCategory? category,
    String query = '',
    BookSortOption sortOption = BookSortOption.highestRated,
  });

  Future<Book> toggleFavorite(String bookId);

  Future<List<BorrowingRecord>> getActiveBorrowings();

  Future<BorrowingRecord> requestBorrowing(String bookId);

  Future<void> returnBook(String borrowingId);
}

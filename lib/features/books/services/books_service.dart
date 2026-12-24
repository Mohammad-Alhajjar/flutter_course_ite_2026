import '../models/library_book.dart';

/// Data source for the books page.
abstract interface class BooksService {
  /// Reads book documents. Throws [AppException] on failure.
  Future<List<LibraryBook>> getBooks();

  /// Reads category names from the `categories` collection.
  Future<List<String>> getCategoryNames();

  /// True when another book already uses [isbn].
  Future<bool> isbnExists(String isbn, {String? excludeId});

  /// Creates a book when [book] has no id, otherwise updates it.
  Future<void> saveBook(LibraryBook book);

  /// Deletes the book document with [id].
  Future<void> deleteBook(String id);
}

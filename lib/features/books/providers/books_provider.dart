import 'package:flutter/foundation.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/strings/strings_manager.dart';
import '../models/library_book.dart';
import '../services/books_service.dart';

/// Sort order of the books table.
enum BookSort { popularity, title, newest }

/// View model for the books page.
class BooksProvider extends ChangeNotifier {
  BooksProvider(this._service);

  final BooksService _service;

  List<LibraryBook> _books = const <LibraryBook>[];
  List<String> _categoryNames = const <String>[];
  bool _hasLoaded = false;
  bool _isLoading = false;
  bool _isSaving = false;
  bool _disposed = false;
  AppException? _error;

  String _searchQuery = '';
  String? _categoryFilter;
  BookAvailability? _availabilityFilter;
  BookSort _sort = BookSort.popularity;
  int _page = 1;
  int _pageSize = ConstantsManager.defaultPageSize;

  bool get hasLoaded => _hasLoaded;
  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
  AppException? get error => _error;
  String get searchQuery => _searchQuery;
  String? get categoryFilter => _categoryFilter;
  BookAvailability? get availabilityFilter => _availabilityFilter;
  BookSort get sort => _sort;
  int get page => _page;
  int get pageSize => _pageSize;
  int get totalTitles => _books.length;

  bool get hasActiveFilters =>
      _searchQuery.trim().isNotEmpty ||
      _categoryFilter != null ||
      _availabilityFilter != null;

  int get totalCopies => _books.fold<int>(
    0,
    (int sum, LibraryBook book) => sum + book.totalCopies,
  );

  int get availableCopies => _books.fold<int>(
    0,
    (int sum, LibraryBook book) => sum + book.availableCopies,
  );

  int get borrowedCopies => _books.fold<int>(
    0,
    (int sum, LibraryBook book) => sum + book.borrowedCopies,
  );

  int get outOfStockCount =>
      _books.where((LibraryBook book) => book.isOutOfStock).length;

  /// Category names from the `categories` collection plus categories used by
  /// books, sorted and de-duplicated.
  List<String> get categories {
    final Set<String> names = <String>{
      ..._categoryNames,
      for (final LibraryBook book in _books)
        if (book.category.isNotEmpty) book.category,
    };
    return names.toList()..sort(
      (String a, String b) => a.toLowerCase().compareTo(b.toLowerCase()),
    );
  }

  List<LibraryBook> get filteredBooks {
    final String query = _searchQuery.trim().toLowerCase();
    final List<LibraryBook> result = _books.where((LibraryBook book) {
      if (_categoryFilter != null && book.category != _categoryFilter) {
        return false;
      }
      if (_availabilityFilter != null &&
          book.availability != _availabilityFilter) {
        return false;
      }
      if (query.isEmpty) {
        return true;
      }
      final bool matches =
          book.title.toLowerCase().contains(query) ||
          book.author.toLowerCase().contains(query) ||
          book.isbn.toLowerCase().contains(query);
      return matches;
    }).toList();

    switch (_sort) {
      case BookSort.popularity:
        result.sort((LibraryBook a, LibraryBook b) {
          final int byCount = b.borrowCount.compareTo(a.borrowCount);
          if (byCount != 0) {
            return byCount;
          }
          return a.title.toLowerCase().compareTo(b.title.toLowerCase());
        });
      case BookSort.title:
        result.sort(
          (LibraryBook a, LibraryBook b) =>
              a.title.toLowerCase().compareTo(b.title.toLowerCase()),
        );
      case BookSort.newest:
        result.sort((LibraryBook a, LibraryBook b) {
          final DateTime? aDate = a.createdAt;
          final DateTime? bDate = b.createdAt;
          if (aDate == null && bDate == null) {
            return 0;
          }
          if (aDate == null) {
            return 1;
          }
          if (bDate == null) {
            return -1;
          }
          return bDate.compareTo(aDate);
        });
    }
    return result;
  }

  int get filteredCount => filteredBooks.length;

  int get pageCount {
    final int count = filteredCount;
    if (count <= 0) {
      return 1;
    }
    return ((count - 1) ~/ _pageSize) + 1;
  }

  List<LibraryBook> get pagedBooks {
    final List<LibraryBook> filtered = filteredBooks;
    final int start = (_page - 1) * _pageSize;
    if (start >= filtered.length || start < 0) {
      return const <LibraryBook>[];
    }
    final int end = (start + _pageSize).clamp(0, filtered.length);
    return filtered.sublist(start, end);
  }

  Future<void> load() => _fetch();

  Future<void> retry() => _fetch();

  Future<void> _fetch() async {
    if (_isLoading) {
      return;
    }
    _isLoading = true;
    _error = null;
    _notify();
    try {
      await _readAll();
      _hasLoaded = true;
    } on AppException catch (error) {
      _error = error;
    } catch (error) {
      _error = AppException.unexpected(error);
    } finally {
      _isLoading = false;
      _notify();
    }
  }

  Future<void> _readAll() async {
    final List<dynamic> results = await Future.wait<dynamic>(<Future<dynamic>>[
      _service.getBooks(),
      _service.getCategoryNames(),
    ]);
    _books = results[0] as List<LibraryBook>;
    _categoryNames = results[1] as List<String>;
    _clampPage();
  }

  void setSearch(String value) {
    if (_searchQuery == value) {
      return;
    }
    _searchQuery = value;
    _page = 1;
    _notify();
  }

  void setCategoryFilter(String? value) {
    if (_categoryFilter == value) {
      return;
    }
    _categoryFilter = value;
    _page = 1;
    _notify();
  }

  void setAvailabilityFilter(BookAvailability? value) {
    if (_availabilityFilter == value) {
      return;
    }
    _availabilityFilter = value;
    _page = 1;
    _notify();
  }

  void setSort(BookSort value) {
    if (_sort == value) {
      return;
    }
    _sort = value;
    _page = 1;
    _notify();
  }

  void clearFilters() {
    _searchQuery = '';
    _categoryFilter = null;
    _availabilityFilter = null;
    _sort = BookSort.popularity;
    _page = 1;
    _notify();
  }

  void setPage(int value) {
    final int next = value.clamp(1, pageCount);
    if (next == _page) {
      return;
    }
    _page = next;
    _notify();
  }

  void setPageSize(int value) {
    if (value == _pageSize || value <= 0) {
      return;
    }
    _pageSize = value;
    _page = 1;
    _notify();
  }

  /// Validates and saves a book. Returns a translation key on failure, or
  /// null on success.
  Future<String?> saveBook(BookInput input) async {
    if (_isSaving) {
      return null;
    }
    final String title = input.title.trim();
    if (title.isEmpty) {
      return StringsManager.booksErrorTitleRequired;
    }
    final String isbn = input.isbn.trim();
    if (isbn.isNotEmpty && !_isValidIsbn(isbn)) {
      return StringsManager.booksErrorIsbnInvalid;
    }
    if (input.totalCopies < 0) {
      return StringsManager.booksErrorTotalInvalid;
    }
    if (input.borrowFee < 0 || input.borrowFee.isNaN) {
      return StringsManager.booksErrorFeeInvalid;
    }

    _isSaving = true;
    _error = null;
    _notify();
    try {
      LibraryBook? existing;
      if (input.id != null) {
        for (final LibraryBook book in _books) {
          if (book.id == input.id) {
            existing = book;
            break;
          }
        }
      }

      if (isbn.isNotEmpty) {
        final String normalized = _normalizeIsbn(isbn);
        final bool localDuplicate = _books.any(
          (LibraryBook book) =>
              book.id != input.id &&
              book.isbn.isNotEmpty &&
              _normalizeIsbn(book.isbn) == normalized,
        );
        if (localDuplicate ||
            await _service.isbnExists(isbn, excludeId: input.id)) {
          return StringsManager.booksErrorIsbnDuplicate;
        }
      }

      final int borrowed = existing?.borrowedCopies ?? 0;
      final int available = input.totalCopies - borrowed;
      final LibraryBook book = LibraryBook(
        id: existing?.id ?? '',
        title: title,
        author: input.author.trim(),
        isbn: isbn,
        category: input.category.trim(),
        totalCopies: input.totalCopies,
        availableCopies: available < 0 ? 0 : available,
        borrowFee: input.borrowFee,
        borrowCount: existing?.borrowCount ?? 0,
        createdAt: existing?.createdAt,
      );
      await _service.saveBook(book);
      await _readAll();
      return null;
    } on AppException catch (error) {
      return error.messageKey;
    } catch (error) {
      return StringsManager.errorUnexpected;
    } finally {
      _isSaving = false;
      _notify();
    }
  }

  /// Deletes a book. Returns a translation key on failure, or null on success.
  Future<String?> deleteBook(String id) async {
    if (_isSaving) {
      return null;
    }
    _isSaving = true;
    _notify();
    try {
      await _service.deleteBook(id);
      await _readAll();
      return null;
    } on AppException catch (error) {
      return error.messageKey;
    } catch (error) {
      return StringsManager.errorUnexpected;
    } finally {
      _isSaving = false;
      _notify();
    }
  }

  bool _isValidIsbn(String value) {
    final String normalized = _normalizeIsbn(value);
    return RegExp(r'^[0-9]{9}[0-9X]$').hasMatch(normalized) ||
        RegExp(r'^[0-9]{13}$').hasMatch(normalized);
  }

  String _normalizeIsbn(String value) =>
      value.replaceAll(RegExp(r'[^0-9Xx]'), '').toUpperCase();

  void _clampPage() {
    final int max = pageCount;
    if (_page > max) {
      _page = max;
    }
    if (_page < 1) {
      _page = 1;
    }
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

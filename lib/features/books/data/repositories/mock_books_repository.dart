import '../../../../core/constants/app_assets.dart';
import '../../../../core/errors/app_failure.dart';
import '../../../borrowing/domain/entities/borrowing_record.dart';
import '../../domain/entities/book.dart';
import '../../domain/entities/book_category.dart';
import '../../domain/repositories/books_repository.dart';

/// In-memory MOCK books and borrowing repository using local sample data.
///
/// Clearly isolated from backend integrations per project guidelines.
/// No backend endpoints, fees, or policies are invented as authoritative rules;
/// sample values mirror the UI reference mockups in `ai_guide/app_pages`.
class MockBooksRepository implements BooksRepository {
  MockBooksRepository() {
    _books = List<Book>.from(_seedBooks);
    _borrowings = <BorrowingRecord>[
      BorrowingRecord(
        id: 'mock-loan-1',
        book: _books[0],
        borrowedAt: DateTime(2026, 12, 14),
        dueDate: DateTime(2026, 12, 28),
        fee: _books[0].borrowingFee,
        status: BorrowingStatus.active,
      ),
      BorrowingRecord(
        id: 'mock-loan-2',
        book: _books[2],
        borrowedAt: DateTime(2026, 12, 16),
        dueDate: DateTime(2026, 12, 30),
        fee: _books[2].borrowingFee,
        status: BorrowingStatus.active,
      ),
    ];
  }

  late List<Book> _books;
  late List<BorrowingRecord> _borrowings;

  static const List<Book> _seedBooks = <Book>[
    Book(
      id: 'clean-code',
      title: 'Clean Code',
      author: 'Robert C. Martin',
      isbn: '978-0132350884',
      category: BookCategory.computerScience,
      coverAsset: AppAssets.bookCleanCode,
      rating: 4.8,
      reviewsCount: 312,
      borrowingFee: 2.50,
      loanPeriodDays: 14,
      availableCopies: 4,
      isFeatured: true,
      isFavorite: true,
      description:
          'A practical handbook of agile software craftsmanship covering naming, functions, comments, formatting, and clean architecture.',
    ),
    Book(
      id: 'pragmatic-programmer',
      title: 'The Pragmatic Programmer',
      author: 'Hunt & Thomas',
      isbn: '978-0135957059',
      category: BookCategory.computerScience,
      coverAsset: AppAssets.bookPragmatic,
      rating: 4.9,
      reviewsCount: 248,
      borrowingFee: 2.50,
      loanPeriodDays: 14,
      availableCopies: 3,
      isFeatured: true,
      description:
          'Timeless software engineering guidance from coding philosophy to maintainable systems and career growth.',
    ),
    Book(
      id: 'atomic-habits',
      title: 'Atomic Habits',
      author: 'James Clear',
      isbn: '978-0735211292',
      category: BookCategory.business,
      coverAsset: AppAssets.bookAtomicHabits,
      rating: 4.9,
      reviewsCount: 540,
      borrowingFee: 2.00,
      loanPeriodDays: 14,
      availableCopies: 6,
      isFeatured: true,
      description:
          'An evidence-based guide to building small, compounding habits that create remarkable long-term results.',
    ),
    Book(
      id: 'dont-make-me-think',
      title: "Don't Make Me Think",
      author: 'Steve Krug',
      isbn: '978-0321965516',
      category: BookCategory.literature,
      coverAsset: AppAssets.bookDontMakeMeThink,
      rating: 4.7,
      reviewsCount: 195,
      borrowingFee: 1.50,
      loanPeriodDays: 14,
      availableCopies: 5,
      isPopular: true,
      description:
          'A concise, common-sense approach to web and mobile usability principles for designers and engineers.',
    ),
    Book(
      id: 'flutter-in-action',
      title: 'Flutter in Action',
      author: 'Eric Windmill',
      isbn: '978-1617296147',
      category: BookCategory.computerScience,
      coverAsset: AppAssets.bookFlutterInAction,
      rating: 4.6,
      reviewsCount: 118,
      borrowingFee: 2.00,
      loanPeriodDays: 14,
      availableCopies: 1,
      isNewArrival: true,
      description:
          'Hands-on guide to building responsive cross-platform mobile applications using Dart and Flutter.',
    ),
    Book(
      id: 'intro-to-algorithms',
      title: 'Intro to Algorithms',
      author: 'Thomas H. Cormen',
      isbn: '978-0262046305',
      category: BookCategory.science,
      coverAsset: AppAssets.bookIntroAlgorithms,
      rating: 4.7,
      reviewsCount: 410,
      borrowingFee: 3.50,
      loanPeriodDays: 21,
      availableCopies: 0,
      isRecommended: true,
      description:
          'Comprehensive academic reference covering data structures, graph algorithms, dynamic programming, and complexity analysis.',
    ),
  ];

  @override
  Future<List<Book>> getBooks({
    BookCategory? category,
    String query = '',
    BookSortOption sortOption = BookSortOption.highestRated,
  }) async {
    final normalizedQuery = query.trim().toLowerCase();

    var results = _books.where((book) {
      if (category != null && book.category != category) {
        return false;
      }
      if (sortOption == BookSortOption.availableOnly && !book.isAvailable) {
        return false;
      }
      if (normalizedQuery.isEmpty) {
        return true;
      }
      return book.title.toLowerCase().contains(normalizedQuery) ||
          book.author.toLowerCase().contains(normalizedQuery) ||
          book.isbn.toLowerCase().contains(normalizedQuery);
    }).toList();

    switch (sortOption) {
      case BookSortOption.highestRated:
      case BookSortOption.availableOnly:
        results.sort((a, b) => b.rating.compareTo(a.rating));
      case BookSortOption.lowestFee:
        results.sort((a, b) => a.borrowingFee.compareTo(b.borrowingFee));
    }

    return List<Book>.unmodifiable(results);
  }

  @override
  Future<Book> toggleFavorite(String bookId) async {
    final index = _books.indexWhere((book) => book.id == bookId);
    if (index == -1) {
      throw const AppFailure(AppFailureCode.unknown, 'Book not found');
    }
    final updated = _books[index].copyWith(
      isFavorite: !_books[index].isFavorite,
    );
    _books[index] = updated;
    return updated;
  }

  @override
  Future<List<BorrowingRecord>> getActiveBorrowings() async {
    final active = _borrowings
        .where((record) => record.status != BorrowingStatus.returned)
        .toList();
    active.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    return List<BorrowingRecord>.unmodifiable(active);
  }

  @override
  Future<BorrowingRecord> requestBorrowing(String bookId) async {
    final index = _books.indexWhere((book) => book.id == bookId);
    if (index == -1) {
      throw const AppFailure(AppFailureCode.unknown, 'Book not found');
    }
    final book = _books[index];
    if (!book.isAvailable) {
      throw const AppFailure(
        AppFailureCode.bookUnavailable,
        'No copies available',
      );
    }

    final updatedBook = book.copyWith(
      availableCopies: book.availableCopies - 1,
    );
    _books[index] = updatedBook;

    final now = DateTime.now();
    final record = BorrowingRecord(
      id: 'mock-loan-${now.millisecondsSinceEpoch}',
      book: updatedBook,
      borrowedAt: now,
      dueDate: now.add(Duration(days: book.loanPeriodDays)),
      fee: book.borrowingFee,
      status: BorrowingStatus.pending,
    );
    _borrowings.add(record);
    return record;
  }

  @override
  Future<void> returnBook(String borrowingId) async {
    final recordIndex = _borrowings.indexWhere((r) => r.id == borrowingId);
    if (recordIndex == -1) {
      return;
    }
    final record = _borrowings[recordIndex];
    _borrowings[recordIndex] = record.copyWith(
      status: BorrowingStatus.returned,
    );

    final bookIndex = _books.indexWhere((b) => b.id == record.book.id);
    if (bookIndex != -1) {
      final book = _books[bookIndex];
      _books[bookIndex] = book.copyWith(
        availableCopies: book.availableCopies + 1,
      );
    }
  }
}

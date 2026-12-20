import '../../../books/domain/entities/book.dart';
import '../../../borrowing/domain/entities/borrowing_record.dart';

sealed class HomeState {
  const HomeState();
}

final class HomeInitial extends HomeState {
  const HomeInitial();
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeLoaded extends HomeState {
  const HomeLoaded({
    required this.featuredBooks,
    required this.popularBook,
    required this.newArrivalBook,
    required this.recommendedBook,
    required this.activeBorrowings,
    required this.unreadNotifications,
  });

  final List<Book> featuredBooks;
  final Book? popularBook;
  final Book? newArrivalBook;
  final Book? recommendedBook;
  final List<BorrowingRecord> activeBorrowings;
  final int unreadNotifications;
}

final class HomeFailure extends HomeState {
  const HomeFailure();
}

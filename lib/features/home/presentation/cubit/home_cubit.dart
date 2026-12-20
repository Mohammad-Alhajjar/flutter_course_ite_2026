import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../books/domain/repositories/books_repository.dart';
import 'home_state.dart';

/// Loads dashboard sections and active borrowing summary.
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._booksRepository) : super(const HomeInitial());

  final BooksRepository _booksRepository;
  int _unreadNotifications = 3;

  Future<void> loadDashboard() async {
    emit(const HomeLoading());
    try {
      final books = await _booksRepository.getBooks();
      final borrowings = await _booksRepository.getActiveBorrowings();

      final featured = books.where((b) => b.isFeatured).toList();
      final popular = books.where((b) => b.isPopular).firstOrNull;
      final newArrival = books.where((b) => b.isNewArrival).firstOrNull;
      final recommended = books.where((b) => b.isRecommended).firstOrNull;

      emit(
        HomeLoaded(
          featuredBooks: featured,
          popularBook: popular,
          newArrivalBook: newArrival,
          recommendedBook: recommended,
          activeBorrowings: borrowings,
          unreadNotifications: _unreadNotifications,
        ),
      );
    } catch (_) {
      emit(const HomeFailure());
    }
  }

  Future<void> markNotificationsRead() async {
    _unreadNotifications = 0;
    final current = state;
    if (current is HomeLoaded) {
      emit(
        HomeLoaded(
          featuredBooks: current.featuredBooks,
          popularBook: current.popularBook,
          newArrivalBook: current.newArrivalBook,
          recommendedBook: current.recommendedBook,
          activeBorrowings: current.activeBorrowings,
          unreadNotifications: 0,
        ),
      );
    }
  }
}

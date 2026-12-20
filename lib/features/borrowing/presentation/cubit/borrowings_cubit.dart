import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../books/domain/repositories/books_repository.dart';
import 'borrowings_state.dart';

/// Manages active borrowings, borrow requests, and book returns.
class BorrowingsCubit extends Cubit<BorrowingsState> {
  BorrowingsCubit(this._booksRepository) : super(const BorrowingsLoading());

  final BooksRepository _booksRepository;

  Future<void> loadBorrowings() async {
    emit(const BorrowingsLoading());
    try {
      final records = await _booksRepository.getActiveBorrowings();
      if (records.isEmpty) {
        emit(const BorrowingsEmpty());
      } else {
        emit(BorrowingsLoaded(records));
      }
    } catch (_) {
      emit(const BorrowingsFailure());
    }
  }

  Future<bool> borrowBook(String bookId) async {
    try {
      await _booksRepository.requestBorrowing(bookId);
      await loadBorrowings();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> returnBook(String borrowingId) async {
    try {
      await _booksRepository.returnBook(borrowingId);
      await loadBorrowings();
    } catch (_) {
      emit(const BorrowingsFailure());
    }
  }
}

import '../models/borrowing_record.dart';

/// Data source for the borrowings page.
abstract interface class BorrowingsService {
  /// Reads borrowing records. Throws [AppException] on failure.
  Future<List<BorrowingRecord>> getBorrowings();

  /// Approves a pending request: marks it active, sets the due date,
  /// decreases available copies and increases the borrow count.
  Future<void> approve(BorrowingRecord record);

  /// Removes a pending request.
  Future<void> reject(BorrowingRecord record);

  /// Registers the return of a loan: marks it returned, stores the return
  /// date and late penalty, and returns the copy to stock.
  Future<void> registerReturn(BorrowingRecord record);
}

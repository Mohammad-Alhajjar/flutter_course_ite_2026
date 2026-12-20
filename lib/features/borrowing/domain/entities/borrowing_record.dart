import '../../../books/domain/entities/book.dart';

enum BorrowingStatus { pending, active, returned }

/// Domain entity representing a member's borrowing request or active loan.
class BorrowingRecord {
  const BorrowingRecord({
    required this.id,
    required this.book,
    required this.borrowedAt,
    required this.dueDate,
    required this.fee,
    required this.status,
  });

  final String id;
  final Book book;
  final DateTime borrowedAt;
  final DateTime dueDate;
  final double fee;
  final BorrowingStatus status;

  BorrowingRecord copyWith({BorrowingStatus? status}) {
    return BorrowingRecord(
      id: id,
      book: book,
      borrowedAt: borrowedAt,
      dueDate: dueDate,
      fee: fee,
      status: status ?? this.status,
    );
  }
}

import '../../../core/models/borrowing_status.dart';
import '../../../core/utils/firestore_parsers.dart';

/// A borrowing document from the `borrowings` collection.
class BorrowingRecord {
  const BorrowingRecord({
    required this.id,
    required this.bookId,
    required this.bookTitle,
    required this.memberId,
    required this.memberName,
    required this.status,
    required this.fee,
    required this.latePenalty,
    this.createdAt,
    this.borrowedAt,
    this.dueDate,
    this.returnedAt,
  });

  final String id;
  final String bookId;
  final String bookTitle;
  final String memberId;
  final String memberName;
  final BorrowingStatus status;
  final double fee;
  final double latePenalty;
  final DateTime? createdAt;
  final DateTime? borrowedAt;
  final DateTime? dueDate;
  final DateTime? returnedAt;

  factory BorrowingRecord.fromMap(String id, Map<String, dynamic> map) {
    return BorrowingRecord(
      id: id,
      bookId: FirestoreParsers.string(map['bookId']).trim(),
      bookTitle: FirestoreParsers.string(map['bookTitle']).trim(),
      memberId: FirestoreParsers.string(map['memberId']).trim(),
      memberName: FirestoreParsers.string(map['memberName']).trim(),
      status: BorrowingStatusX.fromValue(map['status']),
      fee: FirestoreParsers.decimal(map['fee']),
      latePenalty: FirestoreParsers.decimal(map['latePenalty']),
      createdAt: FirestoreParsers.date(map['createdAt']),
      borrowedAt: FirestoreParsers.date(map['borrowedAt']),
      dueDate: FirestoreParsers.date(map['dueDate']),
      returnedAt: FirestoreParsers.date(map['returnedAt']),
    );
  }
}

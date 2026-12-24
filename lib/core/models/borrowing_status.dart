import '../constants/constants_manager.dart';

/// Borrowing status values stored in Firestore.
enum BorrowingStatus { pending, active, returned, overdue }

extension BorrowingStatusX on BorrowingStatus {
  /// Firestore string value for this status.
  String get value => switch (this) {
    BorrowingStatus.pending => ConstantsManager.borrowingStatusPending,
    BorrowingStatus.active => ConstantsManager.borrowingStatusActive,
    BorrowingStatus.returned => ConstantsManager.borrowingStatusReturned,
    BorrowingStatus.overdue => ConstantsManager.borrowingStatusOverdue,
  };

  /// Maps a stored status string to a typed value. Unknown values are
  /// treated as pending so the UI never crashes on bad data.
  static BorrowingStatus fromValue(dynamic raw) {
    switch (raw) {
      case ConstantsManager.borrowingStatusActive:
        return BorrowingStatus.active;
      case ConstantsManager.borrowingStatusReturned:
        return BorrowingStatus.returned;
      case ConstantsManager.borrowingStatusOverdue:
        return BorrowingStatus.overdue;
      default:
        return BorrowingStatus.pending;
    }
  }
}

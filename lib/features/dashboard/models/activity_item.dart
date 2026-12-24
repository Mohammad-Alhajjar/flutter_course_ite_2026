import '../../../core/models/borrowing_status.dart';
import '../../../core/utils/firestore_parsers.dart';

export '../../../core/models/borrowing_status.dart';

/// Event type shown in the activity feed.
enum ActivityType { borrowed, returned, requested, overdue }

extension BorrowingStatusActivity on BorrowingStatus {
  /// Activity type that this status represents.
  ActivityType get activityType => switch (this) {
    BorrowingStatus.pending => ActivityType.requested,
    BorrowingStatus.active => ActivityType.borrowed,
    BorrowingStatus.returned => ActivityType.returned,
    BorrowingStatus.overdue => ActivityType.overdue,
  };
}

/// One row of the Recent Activity table.
class ActivityItem {
  const ActivityItem({
    required this.id,
    required this.memberName,
    required this.bookTitle,
    required this.status,
    required this.date,
  });

  final String id;
  final String memberName;
  final String bookTitle;
  final BorrowingStatus status;

  /// Date of the event (request creation date).
  final DateTime date;

  ActivityType get activityType => status.activityType;

  factory ActivityItem.fromMap(String id, Map<String, dynamic> map) {
    return ActivityItem(
      id: id,
      memberName: FirestoreParsers.string(map['memberName']).trim(),
      bookTitle: FirestoreParsers.string(map['bookTitle']).trim(),
      status: BorrowingStatusX.fromValue(map['status']),
      date:
          FirestoreParsers.date(map['createdAt']) ??
          FirestoreParsers.date(map['borrowedAt']) ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }
}

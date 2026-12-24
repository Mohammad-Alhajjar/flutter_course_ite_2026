import '../../../core/constants/constants_manager.dart';
import '../../../core/utils/firestore_parsers.dart';

/// Reservation status stored in Firestore.
enum ReservationStatus { pending, ready, completed, cancelled }

extension ReservationStatusX on ReservationStatus {
  String get value => switch (this) {
    ReservationStatus.pending => ConstantsManager.reservationStatusPending,
    ReservationStatus.ready => ConstantsManager.reservationStatusReady,
    ReservationStatus.completed => ConstantsManager.reservationStatusCompleted,
    ReservationStatus.cancelled => ConstantsManager.reservationStatusCancelled,
  };

  /// Maps a stored status. Unknown values count as pending.
  static ReservationStatus fromValue(dynamic raw) {
    switch (raw) {
      case ConstantsManager.reservationStatusReady:
        return ReservationStatus.ready;
      case ConstantsManager.reservationStatusCompleted:
        return ReservationStatus.completed;
      case ConstantsManager.reservationStatusCancelled:
        return ReservationStatus.cancelled;
      default:
        return ReservationStatus.pending;
    }
  }
}

/// A reservation document from the `reservations` collection.
class Reservation {
  const Reservation({
    required this.id,
    required this.memberId,
    required this.memberName,
    required this.bookId,
    required this.bookTitle,
    required this.status,
    this.expiresAt,
    this.createdAt,
  });

  final String id;
  final String memberId;
  final String memberName;
  final String bookId;
  final String bookTitle;
  final ReservationStatus status;
  final DateTime? expiresAt;
  final DateTime? createdAt;

  factory Reservation.fromMap(String id, Map<String, dynamic> map) {
    return Reservation(
      id: id,
      memberId: FirestoreParsers.string(map['memberId']).trim(),
      memberName: FirestoreParsers.string(map['memberName']).trim(),
      bookId: FirestoreParsers.string(map['bookId']).trim(),
      bookTitle: FirestoreParsers.string(map['bookTitle']).trim(),
      status: ReservationStatusX.fromValue(map['status']),
      expiresAt: FirestoreParsers.date(map['expiresAt']),
      createdAt: FirestoreParsers.date(map['createdAt']),
    );
  }
}

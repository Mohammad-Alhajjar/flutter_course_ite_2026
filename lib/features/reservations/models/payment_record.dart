import '../../../core/constants/constants_manager.dart';
import '../../../core/utils/firestore_parsers.dart';

/// Type of a payment transaction.
enum PaymentType { borrowingFee, latePenalty, other }

extension PaymentTypeX on PaymentType {
  String get value => switch (this) {
    PaymentType.borrowingFee => ConstantsManager.paymentTypeBorrowingFee,
    PaymentType.latePenalty => ConstantsManager.paymentTypeLatePenalty,
    PaymentType.other => ConstantsManager.paymentTypeOther,
  };

  static PaymentType fromValue(dynamic raw) {
    switch (raw) {
      case ConstantsManager.paymentTypeBorrowingFee:
        return PaymentType.borrowingFee;
      case ConstantsManager.paymentTypeLatePenalty:
        return PaymentType.latePenalty;
      default:
        return PaymentType.other;
    }
  }
}

/// Status of a payment transaction.
enum PaymentStatus { paid, pending, failed }

extension PaymentStatusX on PaymentStatus {
  String get value => switch (this) {
    PaymentStatus.paid => ConstantsManager.paymentStatusPaid,
    PaymentStatus.pending => ConstantsManager.paymentStatusPending,
    PaymentStatus.failed => ConstantsManager.paymentStatusFailed,
  };

  static PaymentStatus fromValue(dynamic raw) {
    switch (raw) {
      case ConstantsManager.paymentStatusPaid:
        return PaymentStatus.paid;
      case ConstantsManager.paymentStatusFailed:
        return PaymentStatus.failed;
      default:
        return PaymentStatus.pending;
    }
  }
}

/// A payment document from the `payments` collection.
class PaymentRecord {
  const PaymentRecord({
    required this.id,
    required this.memberId,
    required this.memberName,
    required this.bookTitle,
    required this.type,
    required this.amount,
    required this.method,
    required this.status,
    this.createdAt,
  });

  final String id;
  final String memberId;
  final String memberName;
  final String bookTitle;
  final PaymentType type;
  final double amount;
  final String method;
  final PaymentStatus status;
  final DateTime? createdAt;

  factory PaymentRecord.fromMap(String id, Map<String, dynamic> map) {
    return PaymentRecord(
      id: id,
      memberId: FirestoreParsers.string(map['memberId']).trim(),
      memberName: FirestoreParsers.string(map['memberName']).trim(),
      bookTitle: FirestoreParsers.string(map['bookTitle']).trim(),
      type: PaymentTypeX.fromValue(map['type']),
      amount: FirestoreParsers.decimal(map['amount']),
      method: FirestoreParsers.string(map['method']).trim(),
      status: PaymentStatusX.fromValue(map['status']),
      createdAt: FirestoreParsers.date(map['createdAt']),
    );
  }
}

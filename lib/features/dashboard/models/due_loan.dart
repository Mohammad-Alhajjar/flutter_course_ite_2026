import '../../../core/utils/firestore_parsers.dart';

/// An active borrowing that is due soon.
class DueLoan {
  const DueLoan({
    required this.id,
    required this.bookTitle,
    required this.memberName,
    required this.dueDate,
  });

  final String id;
  final String bookTitle;
  final String memberName;
  final DateTime dueDate;

  /// Returns null when the document has no usable due date.
  static DueLoan? tryFromMap(String id, Map<String, dynamic> map) {
    final DateTime? dueDate = FirestoreParsers.date(map['dueDate']);
    if (dueDate == null) {
      return null;
    }
    return DueLoan(
      id: id,
      bookTitle: FirestoreParsers.string(map['bookTitle']).trim(),
      memberName: FirestoreParsers.string(map['memberName']).trim(),
      dueDate: dueDate,
    );
  }
}

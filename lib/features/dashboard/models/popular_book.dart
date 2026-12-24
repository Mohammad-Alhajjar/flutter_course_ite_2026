import '../../../core/utils/firestore_parsers.dart';

/// A book ranked by how many times it was borrowed.
class PopularBook {
  const PopularBook({
    required this.id,
    required this.title,
    required this.loanCount,
  });

  final String id;
  final String title;
  final int loanCount;

  factory PopularBook.fromMap(String id, Map<String, dynamic> map) {
    final String title = FirestoreParsers.string(map['title']).trim();
    final String fallbackName = FirestoreParsers.string(map['name']).trim();
    return PopularBook(
      id: id,
      // Older book documents store only a `name` field.
      title: title.isNotEmpty ? title : fallbackName,
      loanCount: FirestoreParsers.integer(map['borrowCount']),
    );
  }
}

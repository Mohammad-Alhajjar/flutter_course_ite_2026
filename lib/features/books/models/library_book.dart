import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/utils/firestore_parsers.dart';

/// Availability state of a book title.
enum BookAvailability { available, partial, unavailable }

/// A book document from the `books` collection.
class LibraryBook {
  const LibraryBook({
    required this.id,
    required this.title,
    required this.author,
    required this.isbn,
    required this.category,
    required this.totalCopies,
    required this.availableCopies,
    required this.borrowFee,
    required this.borrowCount,
    this.createdAt,
  });

  final String id;
  final String title;
  final String author;
  final String isbn;
  final String category;
  final int totalCopies;
  final int availableCopies;
  final double borrowFee;
  final int borrowCount;
  final DateTime? createdAt;

  int get borrowedCopies {
    final int value = totalCopies - availableCopies;
    return value < 0 ? 0 : value;
  }

  bool get isOutOfStock => availableCopies <= 0;

  BookAvailability get availability {
    if (availableCopies <= 0) {
      return BookAvailability.unavailable;
    }
    if (availableCopies >= totalCopies) {
      return BookAvailability.available;
    }
    return BookAvailability.partial;
  }

  /// Reads a book safely. Older documents that only have a `name` field are
  /// shown as a title with one copy.
  factory LibraryBook.fromMap(String id, Map<String, dynamic> map) {
    final String title = FirestoreParsers.string(map['title']).trim();
    final String fallbackName = FirestoreParsers.string(map['name']).trim();
    final int total = map['totalCopies'] == null
        ? 1
        : FirestoreParsers.integer(map['totalCopies']);
    final int safeTotal = total < 0 ? 0 : total;
    final int available = map['availableCopies'] == null
        ? safeTotal
        : FirestoreParsers.integer(map['availableCopies']);
    return LibraryBook(
      id: id,
      title: title.isNotEmpty ? title : fallbackName,
      author: FirestoreParsers.string(map['author']).trim(),
      isbn: FirestoreParsers.string(map['isbn']).trim(),
      category: FirestoreParsers.string(map['category']).trim(),
      totalCopies: safeTotal,
      availableCopies: available.clamp(0, safeTotal),
      borrowFee: FirestoreParsers.decimal(map['borrowFee']),
      borrowCount: FirestoreParsers.integer(map['borrowCount']),
      createdAt: FirestoreParsers.date(map['createdAt']),
    );
  }

  /// Writes all editable fields. `createdAt` is only included when known, so
  /// merge updates keep the original creation date.
  Map<String, dynamic> toMap() {
    final Map<String, dynamic> map = <String, dynamic>{
      'title': title,
      'name': title,
      'author': author,
      'isbn': isbn,
      'category': category,
      'totalCopies': totalCopies,
      'availableCopies': availableCopies,
      'borrowFee': borrowFee,
      'borrowCount': borrowCount,
    };
    if (createdAt != null) {
      map['createdAt'] = Timestamp.fromDate(createdAt!);
    }
    return map;
  }
}

/// Values typed in the add/edit book form.
class BookInput {
  const BookInput({
    this.id,
    required this.title,
    required this.author,
    required this.isbn,
    required this.category,
    required this.totalCopies,
    required this.borrowFee,
  });

  final String? id;
  final String title;
  final String author;
  final String isbn;
  final String category;
  final int totalCopies;
  final double borrowFee;
}

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/utils/firestore_parsers.dart';
import '../models/library_book.dart';
import 'books_service.dart';

/// Firestore implementation of [BooksService].
class FirestoreBooksService implements BooksService {
  FirestoreBooksService(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _books =>
      _firestore.collection(ConstantsManager.booksCollection);

  @override
  Future<List<LibraryBook>> getBooks() {
    return _guard(() async {
      // No orderBy: older documents without `createdAt` must stay visible.
      final QuerySnapshot<Map<String, dynamic>> snapshot = await _books
          .limit(ConstantsManager.booksScanLimit)
          .get();
      return <LibraryBook>[
        for (final QueryDocumentSnapshot<Map<String, dynamic>> doc
            in snapshot.docs)
          LibraryBook.fromMap(doc.id, doc.data()),
      ];
    });
  }

  @override
  Future<List<String>> getCategoryNames() {
    return _guard(() async {
      final QuerySnapshot<Map<String, dynamic>> snapshot = await _firestore
          .collection(ConstantsManager.categoriesCollection)
          .limit(ConstantsManager.dashboardCategoryLimit)
          .get();
      return <String>[
        for (final QueryDocumentSnapshot<Map<String, dynamic>> doc
            in snapshot.docs)
          if (FirestoreParsers.string(doc.data()['name']).trim()
              case final String name when name.isNotEmpty)
            name,
      ];
    });
  }

  @override
  Future<bool> isbnExists(String isbn, {String? excludeId}) {
    return _guard(() async {
      final QuerySnapshot<Map<String, dynamic>> snapshot = await _books
          .where('isbn', isEqualTo: isbn)
          .limit(2)
          .get();
      return snapshot.docs.any(
        (QueryDocumentSnapshot<Map<String, dynamic>> doc) =>
            doc.id != excludeId,
      );
    });
  }

  @override
  Future<void> saveBook(LibraryBook book) {
    return _guard(() async {
      if (book.id.isEmpty) {
        final Map<String, dynamic> data = book.toMap();
        if (!data.containsKey('createdAt')) {
          data['createdAt'] = FieldValue.serverTimestamp();
        }
        await _books.add(data);
      } else {
        await _books.doc(book.id).set(book.toMap(), SetOptions(merge: true));
      }
    });
  }

  @override
  Future<void> deleteBook(String id) {
    return _guard(() => _books.doc(id).delete());
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FirebaseException catch (error) {
      throw AppException.fromFirebase(error);
    }
  }
}

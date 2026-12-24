import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/models/borrowing_status.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/firestore_parsers.dart';
import '../models/borrowing_record.dart';
import 'borrowings_service.dart';

/// Firestore implementation of [BorrowingsService]. Writes use transactions
/// so a borrowing record and its book copy counts stay consistent.
class FirestoreBorrowingsService implements BorrowingsService {
  FirestoreBorrowingsService(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _borrowings =>
      _firestore.collection(ConstantsManager.borrowingsCollection);

  CollectionReference<Map<String, dynamic>> get _books =>
      _firestore.collection(ConstantsManager.booksCollection);

  @override
  Future<List<BorrowingRecord>> getBorrowings() {
    return _guard(() async {
      // No orderBy: older documents without dates must stay visible.
      final QuerySnapshot<Map<String, dynamic>> snapshot = await _borrowings
          .limit(ConstantsManager.borrowingsScanLimit)
          .get();
      return <BorrowingRecord>[
        for (final QueryDocumentSnapshot<Map<String, dynamic>> doc
            in snapshot.docs)
          BorrowingRecord.fromMap(doc.id, doc.data()),
      ];
    });
  }

  @override
  Future<void> approve(BorrowingRecord record) {
    return _guard(() async {
      await _firestore.runTransaction<void>((Transaction transaction) async {
        final DocumentReference<Map<String, dynamic>> recordRef = _borrowings
            .doc(record.id);
        final DocumentSnapshot<Map<String, dynamic>> recordSnap =
            await transaction.get(recordRef);
        if (!recordSnap.exists) {
          throw AppException.validation(StringsManager.borrowingsErrorNotFound);
        }
        final BorrowingStatus status = BorrowingStatusX.fromValue(
          recordSnap.data()?['status'],
        );
        if (status != BorrowingStatus.pending) {
          throw AppException.validation(
            StringsManager.borrowingsErrorNotPending,
          );
        }

        final DateTime now = DateTime.now();
        if (record.bookId.isNotEmpty) {
          final DocumentReference<Map<String, dynamic>> bookRef = _books.doc(
            record.bookId,
          );
          final DocumentSnapshot<Map<String, dynamic>> bookSnap =
              await transaction.get(bookRef);
          final Map<String, dynamic>? book = bookSnap.data();
          if (!bookSnap.exists || book == null) {
            throw AppException.validation(
              StringsManager.borrowingsErrorNoCopies,
            );
          }
          final int total = book['totalCopies'] == null
              ? 1
              : FirestoreParsers.integer(book['totalCopies']);
          final int available = book['availableCopies'] == null
              ? total
              : FirestoreParsers.integer(book['availableCopies']);
          if (available <= 0) {
            throw AppException.validation(
              StringsManager.borrowingsErrorNoCopies,
            );
          }
          transaction.update(bookRef, <String, dynamic>{
            'availableCopies': available - 1,
            'borrowCount': FirestoreParsers.integer(book['borrowCount']) + 1,
          });
        }

        final DateTime borrowedAt = record.borrowedAt ?? now;
        final DateTime dueDate = borrowedAt.add(
          const Duration(days: ConstantsManager.loanPeriodDays),
        );
        transaction.update(recordRef, <String, dynamic>{
          'status': ConstantsManager.borrowingStatusActive,
          'borrowedAt': Timestamp.fromDate(borrowedAt),
          'dueDate': Timestamp.fromDate(dueDate),
        });
      });
    });
  }

  @override
  Future<void> reject(BorrowingRecord record) {
    return _guard(() async {
      await _firestore.runTransaction<void>((Transaction transaction) async {
        final DocumentReference<Map<String, dynamic>> recordRef = _borrowings
            .doc(record.id);
        final DocumentSnapshot<Map<String, dynamic>> recordSnap =
            await transaction.get(recordRef);
        if (!recordSnap.exists) {
          throw AppException.validation(StringsManager.borrowingsErrorNotFound);
        }
        final BorrowingStatus status = BorrowingStatusX.fromValue(
          recordSnap.data()?['status'],
        );
        if (status != BorrowingStatus.pending) {
          throw AppException.validation(
            StringsManager.borrowingsErrorNotPending,
          );
        }
        transaction.delete(recordRef);
      });
    });
  }

  @override
  Future<void> registerReturn(BorrowingRecord record) {
    return _guard(() async {
      await _firestore.runTransaction<void>((Transaction transaction) async {
        final DocumentReference<Map<String, dynamic>> recordRef = _borrowings
            .doc(record.id);
        final DocumentSnapshot<Map<String, dynamic>> recordSnap =
            await transaction.get(recordRef);
        final Map<String, dynamic>? data = recordSnap.data();
        if (!recordSnap.exists || data == null) {
          throw AppException.validation(StringsManager.borrowingsErrorNotFound);
        }
        final BorrowingStatus status = BorrowingStatusX.fromValue(
          data['status'],
        );
        if (status == BorrowingStatus.returned) {
          throw AppException.validation(
            StringsManager.borrowingsErrorAlreadyReturned,
          );
        }

        final DateTime now = DateTime.now();
        final DateTime? dueDate = FirestoreParsers.date(data['dueDate']);
        double penalty = 0;
        if (dueDate != null && now.isAfter(dueDate)) {
          final int daysLate = (now.difference(dueDate).inMinutes / (60 * 24))
              .ceil();
          penalty = daysLate * ConstantsManager.latePenaltyPerDay;
        }
        transaction.update(recordRef, <String, dynamic>{
          'status': ConstantsManager.borrowingStatusReturned,
          'returnedAt': Timestamp.fromDate(now),
          'latePenalty': penalty,
        });

        final String bookId = FirestoreParsers.string(data['bookId']).trim();
        final String targetBookId = bookId.isNotEmpty ? bookId : record.bookId;
        if (targetBookId.isNotEmpty) {
          final DocumentReference<Map<String, dynamic>> bookRef = _books.doc(
            targetBookId,
          );
          final DocumentSnapshot<Map<String, dynamic>> bookSnap =
              await transaction.get(bookRef);
          final Map<String, dynamic>? book = bookSnap.data();
          if (bookSnap.exists && book != null) {
            final int total = book['totalCopies'] == null
                ? 1
                : FirestoreParsers.integer(book['totalCopies']);
            final int safeTotal = total < 0 ? 0 : total;
            final int available = book['availableCopies'] == null
                ? safeTotal
                : FirestoreParsers.integer(book['availableCopies']);
            final int next = (available + 1).clamp(0, safeTotal);
            transaction.update(bookRef, <String, dynamic>{
              'availableCopies': next,
            });
          }
        }
      });
    });
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on AppException {
      rethrow;
    } on FirebaseException catch (error) {
      throw AppException.fromFirebase(error);
    }
  }
}

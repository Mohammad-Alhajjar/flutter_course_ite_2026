import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/models/borrowing_status.dart';
import '../../../core/utils/firestore_parsers.dart';
import '../models/reports_snapshot.dart';
import 'reports_service.dart';

/// Firestore implementation of [ReportsService].
///
/// It reads a bounded sample of books, members and borrowings and calculates
/// the report values in the app. This keeps older documents that miss new
/// optional fields visible.
class FirestoreReportsService implements ReportsService {
  FirestoreReportsService(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<ReportsSnapshot> getReports({
    required DateTime start,
    required DateTime end,
    String? category,
  }) async {
    try {
      final List<dynamic> results =
          await Future.wait<dynamic>(<Future<dynamic>>[
            _firestore
                .collection(ConstantsManager.booksCollection)
                .limit(ConstantsManager.reportsBooksLimit)
                .get(),
            _firestore
                .collection(ConstantsManager.membersCollection)
                .limit(ConstantsManager.membersScanLimit)
                .get(),
            _firestore
                .collection(ConstantsManager.borrowingsCollection)
                .limit(ConstantsManager.borrowingsScanLimit)
                .get(),
          ]);
      final List<QueryDocumentSnapshot<Map<String, dynamic>>> bookDocs =
          (results[0] as QuerySnapshot<Map<String, dynamic>>).docs;
      final List<QueryDocumentSnapshot<Map<String, dynamic>>> memberDocs =
          (results[1] as QuerySnapshot<Map<String, dynamic>>).docs;
      final List<QueryDocumentSnapshot<Map<String, dynamic>>> borrowingDocs =
          (results[2] as QuerySnapshot<Map<String, dynamic>>).docs;

      // Books: categories and loan counts.
      final Set<String> categorySet = <String>{};
      final Map<String, _BookInfo> books = <String, _BookInfo>{};
      for (final QueryDocumentSnapshot<Map<String, dynamic>> doc in bookDocs) {
        final Map<String, dynamic> data = doc.data();
        final String bookCategory = FirestoreParsers.string(
          data['category'],
        ).trim();
        if (bookCategory.isNotEmpty) {
          categorySet.add(bookCategory);
        }
        final String title = FirestoreParsers.string(data['title']).trim();
        final String fallback = FirestoreParsers.string(data['name']).trim();
        books[doc.id] = _BookInfo(
          title: title.isNotEmpty ? title : fallback,
          category: bookCategory,
          storedLoans: FirestoreParsers.integer(data['borrowCount']),
        );
      }

      final bool hasCategory = category != null && category.trim().isNotEmpty;
      final String wantedCategory = hasCategory ? category.trim() : '';
      final Set<String> categoryBookIds = <String>{
        if (hasCategory)
          for (final MapEntry<String, _BookInfo> entry in books.entries)
            if (entry.value.category == wantedCategory) entry.key,
      };

      final Set<String> activeBorrowerIds = <String>{};
      int totalBorrowings = 0;
      int totalReturns = 0;
      int overdueCount = 0;
      double revenue = 0;
      double durationTotal = 0;
      int durationCount = 0;
      final Map<String, int> loansByBook = <String, int>{};
      final Map<String, _MonthTotals> monthTotals = <String, _MonthTotals>{};

      _MonthTotals totalsFor(DateTime date) {
        final String key = _monthKey(date);
        return monthTotals.putIfAbsent(key, _MonthTotals.new);
      }

      for (final QueryDocumentSnapshot<Map<String, dynamic>> doc
          in borrowingDocs) {
        final Map<String, dynamic> data = doc.data();
        final String bookId = FirestoreParsers.string(data['bookId']).trim();
        if (hasCategory && !categoryBookIds.contains(bookId)) {
          continue;
        }
        final BorrowingStatus status = BorrowingStatusX.fromValue(
          data['status'],
        );
        final DateTime? borrowedAt =
            FirestoreParsers.date(data['borrowedAt']) ??
            FirestoreParsers.date(data['createdAt']);
        final DateTime? returnedAt = FirestoreParsers.date(data['returnedAt']);
        final String memberId = FirestoreParsers.string(
          data['memberId'],
        ).trim();
        final double fee = FirestoreParsers.decimal(data['fee']);
        final double penalty = FirestoreParsers.decimal(data['latePenalty']);

        if (bookId.isNotEmpty) {
          loansByBook[bookId] = (loansByBook[bookId] ?? 0) + 1;
        }

        if (borrowedAt != null && _inRange(borrowedAt, start, end)) {
          totalBorrowings += 1;
          totalsFor(borrowedAt).borrowed += 1;
        }
        if (status == BorrowingStatus.overdue &&
            borrowedAt != null &&
            _inRange(borrowedAt, start, end)) {
          overdueCount += 1;
        }
        if (status == BorrowingStatus.returned && returnedAt != null) {
          totalsFor(returnedAt).returned += 1;
          if (_inRange(returnedAt, start, end)) {
            totalReturns += 1;
            revenue += fee + penalty;
            if (borrowedAt != null && returnedAt.isAfter(borrowedAt)) {
              durationTotal +=
                  returnedAt.difference(borrowedAt).inMinutes / (60 * 24);
              durationCount += 1;
            }
          }
        }
        if (status == BorrowingStatus.active && memberId.isNotEmpty) {
          activeBorrowerIds.add(memberId);
        }
      }

      int activeMembers = 0;
      for (final QueryDocumentSnapshot<Map<String, dynamic>> doc
          in memberDocs) {
        if (doc.data()['status'] != ConstantsManager.memberStatusSuspended) {
          activeMembers += 1;
        }
      }
      if (activeMembers == 0 && memberDocs.isEmpty) {
        activeMembers = activeBorrowerIds.length;
      }

      // Most borrowed books, filtered by category when selected.
      final List<ReportPopularBook> popular = <ReportPopularBook>[];
      for (final MapEntry<String, _BookInfo> entry in books.entries) {
        if (hasCategory && entry.value.category != wantedCategory) {
          continue;
        }
        if (entry.value.title.isEmpty) {
          continue;
        }
        final int counted = loansByBook[entry.key] ?? 0;
        final int loans = entry.value.storedLoans > 0
            ? entry.value.storedLoans
            : counted;
        popular.add(
          ReportPopularBook(title: entry.value.title, loanCount: loans),
        );
      }
      popular.sort((ReportPopularBook a, ReportPopularBook b) {
        final int byCount = b.loanCount.compareTo(a.loanCount);
        if (byCount != 0) {
          return byCount;
        }
        return a.title.toLowerCase().compareTo(b.title.toLowerCase());
      });
      final List<ReportPopularBook> topBooks = popular
          .take(ConstantsManager.reportsTopBooksLimit)
          .toList(growable: false);

      // Monthly comparison for the months in the range.
      final List<ReportMonthStat> monthly = <ReportMonthStat>[
        for (final DateTime month in _monthsInRange(start, end))
          ReportMonthStat(
            month: month,
            borrowed: monthTotals[_monthKey(month)]?.borrowed ?? 0,
            returned: monthTotals[_monthKey(month)]?.returned ?? 0,
          ),
      ];

      final List<String> categories = categorySet.toList()
        ..sort(
          (String a, String b) => a.toLowerCase().compareTo(b.toLowerCase()),
        );

      return ReportsSnapshot(
        totalBorrowings: totalBorrowings,
        totalReturns: totalReturns,
        averageDurationDays: durationCount == 0
            ? 0
            : durationTotal / durationCount,
        overdueRatePercent: totalBorrowings == 0
            ? 0
            : overdueCount / totalBorrowings * 100,
        totalRevenue: revenue,
        activeMembers: activeMembers,
        monthly: monthly,
        popularBooks: topBooks,
        availableCategories: categories,
        rangeStart: start,
        rangeEnd: end,
      );
    } on FirebaseException catch (error) {
      throw AppException.fromFirebase(error);
    }
  }

  bool _inRange(DateTime value, DateTime start, DateTime end) =>
      !value.isBefore(start) && !value.isAfter(end);

  String _monthKey(DateTime date) => '${date.year}-${date.month}';

  /// Months from [start] to [end] inclusive, capped to the latest chart
  /// months.
  List<DateTime> _monthsInRange(DateTime start, DateTime end) {
    final List<DateTime> months = <DateTime>[];
    DateTime cursor = DateTime(start.year, start.month);
    final DateTime last = DateTime(end.year, end.month);
    int guard = 0;
    while (!cursor.isAfter(last) && guard < 120) {
      months.add(cursor);
      cursor = DateTime(cursor.year, cursor.month + 1);
      guard += 1;
    }
    if (months.length > ConstantsManager.reportsChartMonths) {
      return months.sublist(
        months.length - ConstantsManager.reportsChartMonths,
      );
    }
    return months;
  }
}

class _BookInfo {
  const _BookInfo({
    required this.title,
    required this.category,
    required this.storedLoans,
  });

  final String title;
  final String category;
  final int storedLoans;
}

class _MonthTotals {
  int borrowed = 0;
  int returned = 0;
}

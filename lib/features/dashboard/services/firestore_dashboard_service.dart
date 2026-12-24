import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/utils/firestore_parsers.dart';
import '../models/activity_item.dart';
import '../models/category_share.dart';
import '../models/dashboard_date_range.dart';
import '../models/dashboard_notification.dart';
import '../models/dashboard_snapshot.dart';
import '../models/due_loan.dart';
import '../models/monthly_stat.dart';
import '../models/popular_book.dart';
import 'dashboard_service.dart';

/// Firestore implementation of [DashboardService].
///
/// It uses count and sum aggregation queries where possible so the dashboard
/// does not download whole collections. It also tolerates simple book
/// documents that only have a `name` field and missing optional collections.
class FirestoreDashboardService implements DashboardService {
  FirestoreDashboardService(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _books =>
      _firestore.collection(ConstantsManager.booksCollection);

  CollectionReference<Map<String, dynamic>> get _members =>
      _firestore.collection(ConstantsManager.membersCollection);

  CollectionReference<Map<String, dynamic>> get _borrowings =>
      _firestore.collection(ConstantsManager.borrowingsCollection);

  @override
  Future<DashboardSnapshot> getDashboardSnapshot({
    required DashboardRangePreset rangePreset,
  }) async {
    final DateTime now = DateTime.now();
    final DashboardDateRange range = DashboardDateRange.resolve(
      rangePreset,
      now,
    );
    final List<DateTime> months = DashboardDateRange.trailingMonths(
      now,
      ConstantsManager.dashboardChartMonths,
    );

    try {
      // Book and borrowing counts use aggregation only, so they need no
      // composite index and work on empty or missing collections.
      final List<dynamic> base = await Future.wait<dynamic>(<Future<dynamic>>[
        _countQuery(_books),
        _countQuery(_borrowings),
      ]);
      final int totalTitles = base[0] as int;
      final int totalBorrowings = base[1] as int;

      final List<dynamic> common = await Future.wait<dynamic>(<Future<dynamic>>[
        _countQuery(_members),
        _countQuery(
          _members.where(
            'status',
            isEqualTo: ConstantsManager.memberStatusActive,
          ),
        ),
        _books.limit(ConstantsManager.dashboardBooksScanLimit).get(),
        _newBooksSince(
          now.subtract(
            const Duration(days: ConstantsManager.dashboardRecentBooksDays),
          ),
        ),
      ]);

      final int totalMembers = common[0] as int;
      final int activeMembers = common[1] as int;
      final List<QueryDocumentSnapshot<Map<String, dynamic>>> bookDocs =
          (common[2] as QuerySnapshot<Map<String, dynamic>>).docs;
      final int newBooks = common[3] as int;
      final _CopyTotals copies = _copyTotalsFromDocs(bookDocs, totalTitles);

      final int pendingRequests;
      final int activeBorrowings;
      final int overdueBorrowings;
      final double revenue;
      final List<MonthlyStat> monthlyBorrowings;
      final List<MonthlyStat> monthlyRevenue;
      final List<ActivityItem> activity;
      final List<DueLoan> upcomingDue;

      if (totalBorrowings == 0) {
        // No borrowing documents yet: skip queries that would need composite
        // indexes on the borrowings collection.
        pendingRequests = 0;
        activeBorrowings = 0;
        overdueBorrowings = 0;
        revenue = 0;
        monthlyBorrowings = _emptyMonthlyStats(months);
        monthlyRevenue = _emptyMonthlyStats(months);
        activity = const <ActivityItem>[];
        upcomingDue = const <DueLoan>[];
      } else {
        final List<dynamic> results =
            await Future.wait<dynamic>(<Future<dynamic>>[
              _countQuery(
                _borrowings.where(
                  'status',
                  isEqualTo: ConstantsManager.borrowingStatusPending,
                ),
              ),
              _countQuery(
                _borrowings.where(
                  'status',
                  isEqualTo: ConstantsManager.borrowingStatusActive,
                ),
              ),
              _countQuery(
                _borrowings.where(
                  'status',
                  isEqualTo: ConstantsManager.borrowingStatusOverdue,
                ),
              ),
              _revenueInRange(range),
              _monthlyBorrowings(months),
              _monthlyRevenue(months),
              _recentActivity(range),
              _upcomingDue(now),
            ]);
        pendingRequests = results[0] as int;
        activeBorrowings = results[1] as int;
        overdueBorrowings = results[2] as int;
        revenue = results[3] as double;
        monthlyBorrowings = results[4] as List<MonthlyStat>;
        monthlyRevenue = results[5] as List<MonthlyStat>;
        activity = results[6] as List<ActivityItem>;
        upcomingDue = results[7] as List<DueLoan>;
      }

      final List<CategoryShare> categoryShares = await _categoryShares(
        bookDocs,
      );
      final List<PopularBook> popularBooks = _popularBooksFromDocs(bookDocs);

      final List<DashboardNotification> notifications = <DashboardNotification>[
        if (overdueBorrowings > 0)
          DashboardNotification(
            topic: NotificationTopic.overdue,
            count: overdueBorrowings,
          ),
        if (pendingRequests > 0)
          DashboardNotification(
            topic: NotificationTopic.pending,
            count: pendingRequests,
          ),
        if (newBooks > 0)
          DashboardNotification(
            topic: NotificationTopic.addedBooks,
            count: newBooks,
          ),
      ];

      return DashboardSnapshot(
        totalTitles: totalTitles,
        totalCopies: copies.totalCopies,
        availableCopies: copies.availableCopies,
        totalMembers: totalMembers,
        activeMembers: activeMembers,
        pendingRequests: pendingRequests,
        activeBorrowings: activeBorrowings,
        overdueBorrowings: overdueBorrowings,
        revenueInRange: revenue,
        monthlyBorrowings: monthlyBorrowings,
        monthlyRevenue: monthlyRevenue,
        categoryShares: categoryShares,
        recentActivity: activity,
        upcomingDue: upcomingDue,
        popularBooks: popularBooks,
        notifications: notifications,
        chartRangeStart: months.first,
        chartRangeEnd: months.last,
      );
    } on FirebaseException catch (error) {
      throw AppException.fromFirebase(error);
    }
  }

  List<MonthlyStat> _emptyMonthlyStats(List<DateTime> months) {
    return <MonthlyStat>[
      for (final DateTime month in months) MonthlyStat(month: month, value: 0),
    ];
  }

  Future<int> _countQuery(Query<Map<String, dynamic>> query) async {
    final AggregateQuerySnapshot snapshot = await query.count().get();
    return snapshot.count ?? 0;
  }

  _CopyTotals _copyTotalsFromDocs(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> bookDocs,
    int totalTitles,
  ) {
    int totalCopies = 0;
    int availableCopies = 0;
    for (final QueryDocumentSnapshot<Map<String, dynamic>> doc in bookDocs) {
      final Map<String, dynamic> map = doc.data();
      // Documents without copy fields (for example legacy books with only a
      // `name`) count as one copy each. A sum aggregation would fail on such
      // documents because the field does not exist.
      final int bookTotal = map['totalCopies'] == null
          ? 1
          : FirestoreParsers.integer(map['totalCopies']);
      final int safeTotal = bookTotal < 0 ? 0 : bookTotal;
      final int bookAvailable = map['availableCopies'] == null
          ? safeTotal
          : FirestoreParsers.integer(map['availableCopies']);
      totalCopies += safeTotal;
      availableCopies += bookAvailable < 0
          ? 0
          : (bookAvailable > safeTotal ? safeTotal : bookAvailable);
    }
    // When the scan limit is reached, count the remaining titles as one copy.
    final int unscannedTitles = totalTitles - bookDocs.length;
    if (unscannedTitles > 0) {
      totalCopies += unscannedTitles;
      availableCopies += unscannedTitles;
    }
    return _CopyTotals(
      totalCopies: totalCopies,
      availableCopies: availableCopies,
    );
  }

  Future<int> _newBooksSince(DateTime since) {
    return _countQuery(
      _books.where(
        'createdAt',
        isGreaterThanOrEqualTo: Timestamp.fromDate(since),
      ),
    );
  }

  Future<double> _revenueInRange(DashboardDateRange range) async {
    final AggregateQuerySnapshot snapshot = await _borrowings
        .where('status', isEqualTo: ConstantsManager.borrowingStatusReturned)
        .where(
          'returnedAt',
          isGreaterThanOrEqualTo: Timestamp.fromDate(range.start),
        )
        .where('returnedAt', isLessThanOrEqualTo: Timestamp.fromDate(range.end))
        .aggregate(sum('fee'), sum('latePenalty'))
        .get();
    return (snapshot.getSum('fee') ?? 0) +
        (snapshot.getSum('latePenalty') ?? 0);
  }

  Future<List<MonthlyStat>> _monthlyBorrowings(List<DateTime> months) async {
    final List<int> counts = await Future.wait<int>(
      months.map((DateTime month) {
        final DateTime start = month;
        final DateTime end = DashboardDateRange.nextMonthStart(month);
        return _countQuery(
          _borrowings
              .where(
                'borrowedAt',
                isGreaterThanOrEqualTo: Timestamp.fromDate(start),
              )
              .where('borrowedAt', isLessThan: Timestamp.fromDate(end)),
        );
      }),
    );
    return <MonthlyStat>[
      for (int i = 0; i < months.length; i++)
        MonthlyStat(month: months[i], value: counts[i].toDouble()),
    ];
  }

  Future<List<MonthlyStat>> _monthlyRevenue(List<DateTime> months) async {
    final List<double> values = await Future.wait<double>(
      months.map((DateTime month) async {
        final DateTime start = month;
        final DateTime end = DashboardDateRange.nextMonthStart(month);
        final AggregateQuerySnapshot snapshot = await _borrowings
            .where(
              'status',
              isEqualTo: ConstantsManager.borrowingStatusReturned,
            )
            .where(
              'returnedAt',
              isGreaterThanOrEqualTo: Timestamp.fromDate(start),
            )
            .where('returnedAt', isLessThan: Timestamp.fromDate(end))
            .aggregate(sum('fee'), sum('latePenalty'))
            .get();
        return (snapshot.getSum('fee') ?? 0) +
            (snapshot.getSum('latePenalty') ?? 0);
      }),
    );
    return <MonthlyStat>[
      for (int i = 0; i < months.length; i++)
        MonthlyStat(month: months[i], value: values[i]),
    ];
  }

  Future<List<CategoryShare>> _categoryShares(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> bookDocs,
  ) async {
    final QuerySnapshot<Map<String, dynamic>> categories = await _firestore
        .collection(ConstantsManager.categoriesCollection)
        .orderBy('name')
        .limit(ConstantsManager.dashboardCategoryLimit)
        .get();
    final List<String> names = <String>[
      for (final QueryDocumentSnapshot<Map<String, dynamic>> doc
          in categories.docs)
        if ((doc.data()['name'] as String?)?.trim() case final String name
            when name.isNotEmpty)
          name,
    ];
    if (names.isEmpty) {
      // No categories collection: group the books by their `category` field
      // when it is present.
      return _categoriesFromBooks(bookDocs);
    }

    final List<int> counts = await Future.wait<int>(
      names.map(
        (String name) => _countQuery(_books.where('category', isEqualTo: name)),
      ),
    );

    return _topShares(<CategoryShare>[
      for (int i = 0; i < names.length; i++)
        if (counts[i] > 0) CategoryShare(name: names[i], bookCount: counts[i]),
    ]);
  }

  List<CategoryShare> _categoriesFromBooks(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> bookDocs,
  ) {
    final Map<String, int> counts = <String, int>{};
    for (final QueryDocumentSnapshot<Map<String, dynamic>> doc in bookDocs) {
      final String category = FirestoreParsers.string(
        doc.data()['category'],
      ).trim();
      if (category.isNotEmpty) {
        counts[category] = (counts[category] ?? 0) + 1;
      }
    }
    return _topShares(<CategoryShare>[
      for (final MapEntry<String, int> entry in counts.entries)
        CategoryShare(name: entry.key, bookCount: entry.value),
    ]);
  }

  List<CategoryShare> _topShares(List<CategoryShare> shares) {
    shares.sort(
      (CategoryShare a, CategoryShare b) => b.bookCount.compareTo(a.bookCount),
    );
    if (shares.length <= ConstantsManager.dashboardTopCategoryCount) {
      return shares;
    }
    final List<CategoryShare> top = shares
        .take(ConstantsManager.dashboardTopCategoryCount)
        .toList(growable: false);
    final int otherCount = shares
        .skip(ConstantsManager.dashboardTopCategoryCount)
        .fold<int>(0, (int sum, CategoryShare item) => sum + item.bookCount);
    return <CategoryShare>[
      ...top,
      CategoryShare(name: '', bookCount: otherCount, isOther: true),
    ];
  }

  List<PopularBook> _popularBooksFromDocs(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> bookDocs,
  ) {
    final List<PopularBook> books = <PopularBook>[];
    for (final QueryDocumentSnapshot<Map<String, dynamic>> doc in bookDocs) {
      final PopularBook book = PopularBook.fromMap(doc.id, doc.data());
      if (book.title.isNotEmpty) {
        books.add(book);
      }
    }
    books.sort((PopularBook a, PopularBook b) {
      final int byCount = b.loanCount.compareTo(a.loanCount);
      if (byCount != 0) {
        return byCount;
      }
      return a.title.toLowerCase().compareTo(b.title.toLowerCase());
    });
    return books
        .take(ConstantsManager.dashboardPopularLimit)
        .toList(growable: false);
  }

  Future<List<ActivityItem>> _recentActivity(DashboardDateRange range) async {
    final QuerySnapshot<Map<String, dynamic>> snapshot = await _borrowings
        .where(
          'createdAt',
          isGreaterThanOrEqualTo: Timestamp.fromDate(range.start),
        )
        .where('createdAt', isLessThanOrEqualTo: Timestamp.fromDate(range.end))
        .orderBy('createdAt', descending: true)
        .limit(ConstantsManager.dashboardActivityLimit)
        .get();
    return <ActivityItem>[
      for (final QueryDocumentSnapshot<Map<String, dynamic>> doc
          in snapshot.docs)
        ActivityItem.fromMap(doc.id, doc.data()),
    ];
  }

  Future<List<DueLoan>> _upcomingDue(DateTime now) async {
    final DateTime windowEnd = now.add(
      const Duration(hours: ConstantsManager.dashboardUpcomingWindowHours),
    );
    final QuerySnapshot<Map<String, dynamic>> snapshot = await _borrowings
        .where('status', isEqualTo: ConstantsManager.borrowingStatusActive)
        .where('dueDate', isGreaterThanOrEqualTo: Timestamp.fromDate(now))
        .where('dueDate', isLessThanOrEqualTo: Timestamp.fromDate(windowEnd))
        .orderBy('dueDate')
        .limit(ConstantsManager.dashboardDueLimit)
        .get();
    final List<DueLoan> loans = <DueLoan>[];
    for (final QueryDocumentSnapshot<Map<String, dynamic>> doc
        in snapshot.docs) {
      final DueLoan? loan = DueLoan.tryFromMap(doc.id, doc.data());
      if (loan != null) {
        loans.add(loan);
      }
    }
    return loans;
  }
}

class _CopyTotals {
  const _CopyTotals({required this.totalCopies, required this.availableCopies});

  final int totalCopies;
  final int availableCopies;
}

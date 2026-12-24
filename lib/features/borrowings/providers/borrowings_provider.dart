import 'package:flutter/foundation.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/models/borrowing_status.dart';
import '../../../core/strings/strings_manager.dart';
import '../models/borrowing_record.dart';
import '../services/borrowings_service.dart';

/// View model for the borrowings page.
class BorrowingsProvider extends ChangeNotifier {
  BorrowingsProvider(this._service);

  final BorrowingsService _service;

  List<BorrowingRecord> _records = const <BorrowingRecord>[];
  bool _hasLoaded = false;
  bool _isLoading = false;
  bool _isBusy = false;
  bool _disposed = false;
  AppException? _error;
  BorrowingStatus _tab = BorrowingStatus.pending;
  String? _selectedId;

  bool get hasLoaded => _hasLoaded;
  bool get isLoading => _isLoading;
  bool get isBusy => _isBusy;
  AppException? get error => _error;
  BorrowingStatus get tab => _tab;

  int countOf(BorrowingStatus status) => _records
      .where((BorrowingRecord record) => record.status == status)
      .length;

  int get pendingCount => countOf(BorrowingStatus.pending);
  int get activeCount => countOf(BorrowingStatus.active);
  int get returnedCount => countOf(BorrowingStatus.returned);
  int get overdueCount => countOf(BorrowingStatus.overdue);

  /// Records for the selected tab, in a useful order.
  List<BorrowingRecord> get visibleRecords {
    final List<BorrowingRecord> result = _records
        .where((BorrowingRecord record) => record.status == _tab)
        .toList();
    switch (_tab) {
      case BorrowingStatus.pending:
        result.sort(_byDateAsc((BorrowingRecord r) => r.createdAt));
        break;
      case BorrowingStatus.active:
      case BorrowingStatus.overdue:
        result.sort(_byDateAsc((BorrowingRecord r) => r.dueDate));
        break;
      case BorrowingStatus.returned:
        result.sort(_byDateDesc((BorrowingRecord r) => r.returnedAt));
        break;
    }
    return result;
  }

  BorrowingRecord? get selectedRecord {
    final List<BorrowingRecord> visible = visibleRecords;
    if (visible.isEmpty) {
      return null;
    }
    for (final BorrowingRecord record in visible) {
      if (record.id == _selectedId) {
        return record;
      }
    }
    return visible.first;
  }

  Future<void> load() => _fetch();

  Future<void> retry() => _fetch();

  Future<void> _fetch() async {
    if (_isLoading) {
      return;
    }
    _isLoading = true;
    _error = null;
    _notify();
    try {
      await _readAll();
      _hasLoaded = true;
    } on AppException catch (error) {
      _error = error;
    } catch (error) {
      _error = AppException.unexpected(error);
    } finally {
      _isLoading = false;
      _notify();
    }
  }

  Future<void> _readAll() async {
    _records = await _service.getBorrowings();
  }

  void setTab(BorrowingStatus status) {
    if (_tab == status) {
      return;
    }
    _tab = status;
    _selectedId = null;
    _notify();
  }

  void selectRecord(String id) {
    if (_selectedId == id) {
      return;
    }
    _selectedId = id;
    _notify();
  }

  /// Approves a pending request. Returns a translation key on failure, or
  /// null on success.
  Future<String?> approve(BorrowingRecord record) =>
      _run(() => _service.approve(record));

  /// Rejects a pending request. Returns a translation key on failure, or
  /// null on success.
  Future<String?> reject(BorrowingRecord record) =>
      _run(() => _service.reject(record));

  /// Registers the return of a loan. Returns a translation key on failure, or
  /// null on success.
  Future<String?> registerReturn(BorrowingRecord record) =>
      _run(() => _service.registerReturn(record));

  Future<String?> _run(Future<void> Function() action) async {
    if (_isBusy) {
      return null;
    }
    _isBusy = true;
    _notify();
    try {
      await action();
      await _readAll();
      return null;
    } on AppException catch (error) {
      return error.messageKey;
    } catch (error) {
      return StringsManager.errorUnexpected;
    } finally {
      _isBusy = false;
      _notify();
    }
  }

  Comparator<BorrowingRecord> _byDateAsc(
    DateTime? Function(BorrowingRecord) pick,
  ) {
    return (BorrowingRecord a, BorrowingRecord b) {
      final DateTime? first = pick(a);
      final DateTime? second = pick(b);
      if (first == null && second == null) {
        return 0;
      }
      if (first == null) {
        return 1;
      }
      if (second == null) {
        return -1;
      }
      return first.compareTo(second);
    };
  }

  Comparator<BorrowingRecord> _byDateDesc(
    DateTime? Function(BorrowingRecord) pick,
  ) {
    return (BorrowingRecord a, BorrowingRecord b) {
      final DateTime? first = pick(a);
      final DateTime? second = pick(b);
      if (first == null && second == null) {
        return 0;
      }
      if (first == null) {
        return 1;
      }
      if (second == null) {
        return -1;
      }
      return second.compareTo(first);
    };
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

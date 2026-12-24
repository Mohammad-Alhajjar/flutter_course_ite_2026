import 'package:flutter/foundation.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/strings/strings_manager.dart';
import '../../dashboard/models/dashboard_date_range.dart';
import '../models/reports_snapshot.dart';
import '../services/reports_service.dart';

/// Report type filter for the generated reports table.
enum ReportTypeFilter { all, circulation, financial, members }

/// Rows available in the generated reports table.
enum GeneratedReportKind {
  circulationAudit,
  revenueLedger,
  overdueReport,
  membersSummary,
}

/// View model for the reports page.
class ReportsProvider extends ChangeNotifier {
  ReportsProvider(this._service) {
    final DashboardDateRange range = DashboardDateRange.resolve(
      _preset,
      DateTime.now(),
    );
    _start = range.start;
    _end = range.end;
  }

  final ReportsService _service;

  ReportsSnapshot? _snapshot;
  bool _hasLoaded = false;
  bool _isLoading = false;
  bool _disposed = false;
  AppException? _error;
  DashboardRangePreset _preset = DashboardRangePreset.fallSemester;
  late DateTime _start;
  late DateTime _end;
  String? _category;
  ReportTypeFilter _type = ReportTypeFilter.all;
  String? _rangeErrorKey;

  ReportsSnapshot? get snapshot => _snapshot;
  bool get hasLoaded => _hasLoaded;
  bool get isLoading => _isLoading;
  AppException? get error => _error;
  DashboardRangePreset get preset => _preset;
  DateTime get start => _start;
  DateTime get end => _end;
  String? get category => _category;
  ReportTypeFilter get reportType => _type;
  String? get rangeErrorKey => _rangeErrorKey;

  List<String> get categories =>
      _snapshot?.availableCategories ?? const <String>[];

  List<GeneratedReportKind> get visibleReports => switch (_type) {
    ReportTypeFilter.all => GeneratedReportKind.values,
    ReportTypeFilter.circulation => const <GeneratedReportKind>[
      GeneratedReportKind.circulationAudit,
      GeneratedReportKind.overdueReport,
    ],
    ReportTypeFilter.financial => const <GeneratedReportKind>[
      GeneratedReportKind.revenueLedger,
    ],
    ReportTypeFilter.members => const <GeneratedReportKind>[
      GeneratedReportKind.membersSummary,
    ],
  };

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
      _snapshot = await _service.getReports(
        start: _start,
        end: _end,
        category: _category,
      );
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

  Future<void> setPreset(DashboardRangePreset preset) async {
    if (preset == _preset && _rangeErrorKey == null) {
      return;
    }
    final DashboardDateRange range = DashboardDateRange.resolve(
      preset,
      DateTime.now(),
    );
    _preset = preset;
    _start = range.start;
    _end = range.end;
    _rangeErrorKey = null;
    await _fetch();
  }

  Future<void> setStart(DateTime date) async {
    final DateTime value = DateTime(date.year, date.month, date.day);
    if (value.isAfter(_end)) {
      _rangeErrorKey = StringsManager.reportsErrorRangeInvalid;
      _notify();
      return;
    }
    _rangeErrorKey = null;
    _start = value;
    await _fetch();
  }

  Future<void> setEnd(DateTime date) async {
    final DateTime value = DateTime(
      date.year,
      date.month,
      date.day,
      23,
      59,
      59,
      999,
    );
    if (value.isBefore(_start)) {
      _rangeErrorKey = StringsManager.reportsErrorRangeInvalid;
      _notify();
      return;
    }
    _rangeErrorKey = null;
    _end = value;
    await _fetch();
  }

  Future<void> setCategory(String? value) async {
    if (value == _category) {
      return;
    }
    _category = value;
    await _fetch();
  }

  void setReportType(ReportTypeFilter value) {
    if (value == _type) {
      return;
    }
    _type = value;
    _notify();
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

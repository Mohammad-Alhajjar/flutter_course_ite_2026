import 'package:flutter/foundation.dart';

import '../../../core/errors/app_exception.dart';
import '../models/dashboard_date_range.dart';
import '../models/dashboard_snapshot.dart';
import '../services/dashboard_service.dart';

/// View model for the dashboard page.
class DashboardProvider extends ChangeNotifier {
  DashboardProvider(this._service);

  final DashboardService _service;

  DashboardRangePreset _rangePreset = DashboardRangePreset.last30Days;
  DashboardSnapshot? _snapshot;
  AppException? _error;
  bool _isLoading = false;
  bool _disposed = false;

  DashboardRangePreset get rangePreset => _rangePreset;

  DashboardSnapshot? get snapshot => _snapshot;

  AppException? get error => _error;

  bool get isLoading => _isLoading;

  bool get hasData => _snapshot != null;

  /// Loads the dashboard for the current range. Does nothing while a load is
  /// already running, so repeated taps cannot send duplicate requests.
  Future<void> load() => _fetch();

  Future<void> retry() => _fetch();

  /// Changes the date range and reloads. Ignored while loading.
  Future<void> setRangePreset(DashboardRangePreset preset) async {
    if (preset == _rangePreset || _isLoading) {
      return;
    }
    _rangePreset = preset;
    await _fetch();
  }

  Future<void> _fetch() async {
    if (_isLoading) {
      return;
    }
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final DashboardSnapshot snapshot = await _service.getDashboardSnapshot(
        rangePreset: _rangePreset,
      );
      if (_disposed) {
        return;
      }
      _snapshot = snapshot;
    } on AppException catch (error) {
      if (_disposed) {
        return;
      }
      _error = error;
    } catch (error) {
      if (_disposed) {
        return;
      }
      _error = AppException.unexpected(error);
    } finally {
      _isLoading = false;
      if (!_disposed) {
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

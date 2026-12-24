import 'package:flutter/foundation.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/strings/strings_manager.dart';
import '../models/payment_record.dart';
import '../models/reservation.dart';
import '../models/reservations_payments_data.dart';
import '../services/reservations_service.dart';

/// Section shown on the reservations page.
enum ReservationsSection { reservations, payments }

/// View model for the reservations and payments page.
class ReservationsProvider extends ChangeNotifier {
  ReservationsProvider(this._service);

  final ReservationsService _service;

  List<Reservation> _reservations = const <Reservation>[];
  List<PaymentRecord> _payments = const <PaymentRecord>[];
  bool _hasLoaded = false;
  bool _isLoading = false;
  bool _isBusy = false;
  bool _disposed = false;
  AppException? _error;
  ReservationsSection _section = ReservationsSection.reservations;

  bool get hasLoaded => _hasLoaded;
  bool get isLoading => _isLoading;
  bool get isBusy => _isBusy;
  AppException? get error => _error;
  ReservationsSection get section => _section;

  int get totalReservations => _reservations.length;

  int _reservationCount(ReservationStatus status) =>
      _reservations.where((Reservation item) => item.status == status).length;

  int get pendingReservations => _reservationCount(ReservationStatus.pending);
  int get readyReservations => _reservationCount(ReservationStatus.ready);
  int get cancelledReservations =>
      _reservationCount(ReservationStatus.cancelled);

  /// Reservations in queue order: ready first, then pending, then closed.
  List<Reservation> get reservations {
    final List<Reservation> result = List<Reservation>.of(_reservations);
    result.sort((Reservation a, Reservation b) {
      final int byStatus = _statusRank(
        a.status,
      ).compareTo(_statusRank(b.status));
      if (byStatus != 0) {
        return byStatus;
      }
      final DateTime? first = a.createdAt;
      final DateTime? second = b.createdAt;
      if (first == null && second == null) {
        return a.id.compareTo(b.id);
      }
      if (first == null) {
        return 1;
      }
      if (second == null) {
        return -1;
      }
      return first.compareTo(second);
    });
    return result;
  }

  /// Queue position per reservation id, ranked per book from the request date.
  Map<String, int> get queuePositions {
    final Map<String, List<Reservation>> groups = <String, List<Reservation>>{};
    for (final Reservation item in _reservations) {
      if (item.status != ReservationStatus.pending &&
          item.status != ReservationStatus.ready) {
        continue;
      }
      final String key = item.bookId.isEmpty ? item.id : item.bookId;
      groups.putIfAbsent(key, () => <Reservation>[]).add(item);
    }
    final Map<String, int> positions = <String, int>{};
    for (final List<Reservation> group in groups.values) {
      group.sort((Reservation a, Reservation b) {
        final DateTime? first = a.createdAt;
        final DateTime? second = b.createdAt;
        if (first == null && second == null) {
          return a.id.compareTo(b.id);
        }
        if (first == null) {
          return 1;
        }
        if (second == null) {
          return -1;
        }
        return first.compareTo(second);
      });
      for (int i = 0; i < group.length; i++) {
        positions[group[i].id] = i + 1;
      }
    }
    return positions;
  }

  /// Payments newest first.
  List<PaymentRecord> get payments {
    final List<PaymentRecord> result = List<PaymentRecord>.of(_payments);
    result.sort((PaymentRecord a, PaymentRecord b) {
      final DateTime? first = a.createdAt;
      final DateTime? second = b.createdAt;
      if (first == null && second == null) {
        return a.id.compareTo(b.id);
      }
      if (first == null) {
        return 1;
      }
      if (second == null) {
        return -1;
      }
      return second.compareTo(first);
    });
    return result;
  }

  double get totalRevenue => _payments
      .where((PaymentRecord item) => item.status == PaymentStatus.paid)
      .fold<double>(0, (double sum, PaymentRecord item) => sum + item.amount);

  double get borrowingFees => _payments
      .where(
        (PaymentRecord item) =>
            item.status == PaymentStatus.paid &&
            item.type == PaymentType.borrowingFee,
      )
      .fold<double>(0, (double sum, PaymentRecord item) => sum + item.amount);

  double get latePenalties => _payments
      .where(
        (PaymentRecord item) =>
            item.status == PaymentStatus.paid &&
            item.type == PaymentType.latePenalty,
      )
      .fold<double>(0, (double sum, PaymentRecord item) => sum + item.amount);

  double get pendingPayments => _payments
      .where((PaymentRecord item) => item.status == PaymentStatus.pending)
      .fold<double>(0, (double sum, PaymentRecord item) => sum + item.amount);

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
    final ReservationsPaymentsData data = await _service.load();
    _reservations = data.reservations;
    _payments = data.payments;
  }

  void setSection(ReservationsSection value) {
    if (_section == value) {
      return;
    }
    _section = value;
    _notify();
  }

  /// Approves a pending reservation. Returns a translation key on failure, or
  /// null on success.
  Future<String?> approveReservation(Reservation reservation) =>
      _run(() => _service.approveReservation(reservation));

  /// Marks a ready reservation as completed. Returns a translation key on
  /// failure, or null on success.
  Future<String?> completeReservation(Reservation reservation) =>
      _run(() => _service.completeReservation(reservation));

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

  int _statusRank(ReservationStatus status) => switch (status) {
    ReservationStatus.ready => 0,
    ReservationStatus.pending => 1,
    ReservationStatus.completed => 2,
    ReservationStatus.cancelled => 3,
  };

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

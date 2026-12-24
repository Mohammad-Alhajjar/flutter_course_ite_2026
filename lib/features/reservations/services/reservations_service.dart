import '../models/reservation.dart';
import '../models/reservations_payments_data.dart';

/// Data source for the reservations and payments page.
abstract interface class ReservationsService {
  /// Reads reservations and payments. Throws [AppException] on failure.
  Future<ReservationsPaymentsData> load();

  /// Moves a pending reservation to `ready`.
  Future<void> approveReservation(Reservation reservation);

  /// Moves a ready reservation to `completed`.
  Future<void> completeReservation(Reservation reservation);
}

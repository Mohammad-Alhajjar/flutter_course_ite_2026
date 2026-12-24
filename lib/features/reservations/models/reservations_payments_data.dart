import 'payment_record.dart';
import 'reservation.dart';

/// Reservations and payments read together for the page.
class ReservationsPaymentsData {
  const ReservationsPaymentsData({
    required this.reservations,
    required this.payments,
  });

  final List<Reservation> reservations;
  final List<PaymentRecord> payments;
}

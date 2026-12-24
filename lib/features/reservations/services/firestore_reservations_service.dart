import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/strings/strings_manager.dart';
import '../models/payment_record.dart';
import '../models/reservation.dart';
import '../models/reservations_payments_data.dart';
import 'reservations_service.dart';

/// Firestore implementation of [ReservationsService].
class FirestoreReservationsService implements ReservationsService {
  FirestoreReservationsService(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _reservations =>
      _firestore.collection(ConstantsManager.reservationsCollection);

  CollectionReference<Map<String, dynamic>> get _payments =>
      _firestore.collection(ConstantsManager.paymentsCollection);

  @override
  Future<ReservationsPaymentsData> load() {
    return _guard(() async {
      // No orderBy: older documents without dates must stay visible.
      final List<dynamic> results =
          await Future.wait<dynamic>(<Future<dynamic>>[
            _reservations.limit(ConstantsManager.reservationsScanLimit).get(),
            _payments.limit(ConstantsManager.paymentsScanLimit).get(),
          ]);
      final QuerySnapshot<Map<String, dynamic>> reservationSnapshot =
          results[0] as QuerySnapshot<Map<String, dynamic>>;
      final QuerySnapshot<Map<String, dynamic>> paymentSnapshot =
          results[1] as QuerySnapshot<Map<String, dynamic>>;
      return ReservationsPaymentsData(
        reservations: <Reservation>[
          for (final QueryDocumentSnapshot<Map<String, dynamic>> doc
              in reservationSnapshot.docs)
            Reservation.fromMap(doc.id, doc.data()),
        ],
        payments: <PaymentRecord>[
          for (final QueryDocumentSnapshot<Map<String, dynamic>> doc
              in paymentSnapshot.docs)
            PaymentRecord.fromMap(doc.id, doc.data()),
        ],
      );
    });
  }

  @override
  Future<void> approveReservation(Reservation reservation) => _updateStatus(
    reservation.id,
    from: ReservationStatus.pending,
    to: ReservationStatus.ready,
    wrongStateKey: StringsManager.reservationsErrorNotPending,
  );

  @override
  Future<void> completeReservation(Reservation reservation) => _updateStatus(
    reservation.id,
    from: ReservationStatus.ready,
    to: ReservationStatus.completed,
    wrongStateKey: StringsManager.reservationsErrorNotReady,
  );

  Future<void> _updateStatus(
    String id, {
    required ReservationStatus from,
    required ReservationStatus to,
    required String wrongStateKey,
  }) {
    return _guard(() async {
      await _firestore.runTransaction<void>((Transaction transaction) async {
        final DocumentReference<Map<String, dynamic>> ref = _reservations.doc(
          id,
        );
        final DocumentSnapshot<Map<String, dynamic>> snapshot =
            await transaction.get(ref);
        final Map<String, dynamic>? data = snapshot.data();
        if (!snapshot.exists || data == null) {
          throw AppException.validation(
            StringsManager.reservationsErrorNotFound,
          );
        }
        final ReservationStatus current = ReservationStatusX.fromValue(
          data['status'],
        );
        if (current != from) {
          throw AppException.validation(wrongStateKey);
        }
        transaction.update(ref, <String, dynamic>{'status': to.value});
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

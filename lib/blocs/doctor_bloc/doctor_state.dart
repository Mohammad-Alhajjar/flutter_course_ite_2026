part of 'doctor_bloc.dart';

@immutable
sealed class DoctorState {}

final class DoctorInitial extends DoctorState {}

final class DoctorSuccess extends DoctorState {
  final List<DoctorModel> doctors;

  DoctorSuccess({required this.doctors});
}

final class DoctorLoading extends DoctorState {}

final class DoctorFailure extends DoctorState {
  final String failureMessage;

  DoctorFailure({required this.failureMessage});
}

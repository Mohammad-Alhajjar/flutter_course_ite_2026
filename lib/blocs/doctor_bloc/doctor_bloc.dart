import 'package:bloc_session_2/core/resources/app_strings.dart';
import 'package:bloc_session_2/models/doctor_model.dart';
import 'package:bloc_session_2/services/doctor_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'doctor_event.dart';
part 'doctor_state.dart';

class DoctorBloc extends Bloc<DoctorEvent, DoctorState> {
  DoctorService doctorService = DoctorService();
  DoctorBloc() : super(DoctorInitial()) {
    on<GetAllDoctorsEvent>((event, emit) async {
      emit(DoctorLoading());
      List<DoctorModel>? result = await doctorService.getAll();
      if (result != null) {
        emit(DoctorSuccess(doctors: result));
      } else {
        emit(
          DoctorFailure(failureMessage: AppStrings.getAllDatafailureMessage),
        );
      }
    });
  }
}

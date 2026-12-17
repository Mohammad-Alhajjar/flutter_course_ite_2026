import 'package:bloc_session_2/core/resources/app_strings.dart';
import 'package:bloc_session_2/models/login_model.dart';
import 'package:bloc_session_2/services/auth_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthService authService = AuthService();
  AuthBloc() : super(AuthInitial()) {
    on<LoginEvent>((event, emit) async {
      emit(AuthLoading());
      bool isLogged = await authService.login(
        loginInfo: LoginModel(
          email: event.loginInfo.email,
          password: event.loginInfo.password,
        ),
      );
      if (isLogged) {
        emit(AuthSuccess());
      } else {
        emit(AuthFailure(failureMessage: AppStrings.loginFailurteMessage));
      }
    });
  }
}

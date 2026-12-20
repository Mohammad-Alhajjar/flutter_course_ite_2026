import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/app_failure.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_state.dart';

/// Coordinates login, registration, and logout presentation state.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository)
    : super(
        _repository.currentUser != null
            ? AuthAuthenticated(_repository.currentUser!)
            : const AuthUnauthenticated(),
      );

  final AuthRepository _repository;

  Future<void> signIn({
    required String countryCode,
    required String phoneNumber,
    required String password,
    required bool rememberMe,
  }) async {
    if (state is AuthLoading) {
      return;
    }
    emit(const AuthLoading());
    try {
      final normalized = Validators.formatE164(countryCode, phoneNumber);
      final user = await _repository.signIn(
        phoneNumber: normalized,
        password: password,
        rememberMe: rememberMe,
      );
      emit(AuthAuthenticated(user));
    } on AppFailure catch (failure) {
      emit(AuthFailure(failure.code));
    } catch (_) {
      emit(const AuthFailure(AppFailureCode.unknown));
    }
  }

  Future<void> register({
    required String fullName,
    required String countryCode,
    required String phoneNumber,
    required String password,
    String? email,
  }) async {
    if (state is AuthLoading) {
      return;
    }
    emit(const AuthLoading());
    try {
      final normalized = Validators.formatE164(countryCode, phoneNumber);
      final user = await _repository.register(
        fullName: fullName,
        phoneNumber: normalized,
        password: password,
        email: email,
      );
      emit(AuthAuthenticated(user));
    } on AppFailure catch (failure) {
      emit(AuthFailure(failure.code));
    } catch (_) {
      emit(const AuthFailure(AppFailureCode.unknown));
    }
  }

  Future<void> signOut() async {
    if (state is AuthLoading) {
      return;
    }
    emit(const AuthLoading());
    try {
      await _repository.signOut();
      emit(const AuthUnauthenticated());
    } catch (_) {
      emit(const AuthFailure(AppFailureCode.unknown));
    }
  }
}

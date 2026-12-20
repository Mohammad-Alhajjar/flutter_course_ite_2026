import '../../../../core/errors/app_failure.dart';
import '../../domain/entities/user_account.dart';

sealed class AuthState {
  const AuthState();
}

final class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

final class AuthLoading extends AuthState {
  const AuthLoading();
}

final class AuthAuthenticated extends AuthState {
  const AuthAuthenticated(this.user);

  final UserAccount user;
}

final class AuthFailure extends AuthState {
  const AuthFailure(this.code);

  final AppFailureCode code;
}

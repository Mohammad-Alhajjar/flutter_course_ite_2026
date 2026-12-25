part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

final class LoginEvent extends AuthEvent {
  final LoginModel loginInfo;

  LoginEvent({required this.loginInfo});
}

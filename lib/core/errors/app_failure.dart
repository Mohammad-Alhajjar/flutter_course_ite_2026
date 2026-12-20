/// Categorized application failures without exposing technical internals.
enum AppFailureCode {
  invalidCredentials,
  phoneAlreadyRegistered,
  bookUnavailable,
  network,
  unknown,
}

class AppFailure implements Exception {
  const AppFailure(this.code, [this.debugMessage]);

  final AppFailureCode code;
  final String? debugMessage;

  @override
  String toString() => 'AppFailure($code)';
}

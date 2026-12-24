import 'package:firebase_core/firebase_core.dart' show FirebaseException;

import '../strings/strings_manager.dart';

/// Categories of failures that the UI can react to.
enum AppErrorType { validation, network, permission, indexRequired, unexpected }

/// Application-level error with a safe, translatable message key.
///
/// Raw Firebase or network exceptions must be converted to this type before
/// they reach a Provider or a Page.
class AppException implements Exception {
  const AppException(this.type, this.messageKey, {this.cause});

  final AppErrorType type;
  final String messageKey;
  final Object? cause;

  factory AppException.validation(String messageKey) =>
      AppException(AppErrorType.validation, messageKey);

  factory AppException.unexpected([Object? cause]) => AppException(
    AppErrorType.unexpected,
    StringsManager.errorUnexpected,
    cause: cause,
  );

  /// Converts a Firestore/Firebase failure to a user-safe [AppException].
  factory AppException.fromFirebase(FirebaseException error) {
    switch (error.code) {
      case 'unavailable':
      case 'deadline-exceeded':
      case 'network-request-failed':
        return AppException(
          AppErrorType.network,
          StringsManager.errorNetwork,
          cause: error,
        );
      case 'permission-denied':
      case 'unauthenticated':
        return AppException(
          AppErrorType.permission,
          StringsManager.errorPermission,
          cause: error,
        );
      case 'failed-precondition':
        return AppException(
          AppErrorType.indexRequired,
          StringsManager.errorIndexRequired,
          cause: error,
        );
      default:
        return AppException.unexpected(error);
    }
  }

  @override
  String toString() => 'AppException($type, $messageKey)';
}

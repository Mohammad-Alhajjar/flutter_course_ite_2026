import '../entities/user_account.dart';

/// Repository contract for phone/password authentication.
abstract interface class AuthRepository {
  UserAccount? get currentUser;

  Future<UserAccount> signIn({
    required String phoneNumber,
    required String password,
    required bool rememberMe,
  });

  Future<UserAccount> register({
    required String fullName,
    required String phoneNumber,
    required String password,
    String? email,
  });

  Future<void> signOut();
}

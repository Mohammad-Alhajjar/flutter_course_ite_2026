import '../../../../core/constants/app_assets.dart';
import '../../../../core/errors/app_failure.dart';
import '../../domain/entities/user_account.dart';
import '../../domain/repositories/auth_repository.dart';

/// In-memory MOCK authentication repository used while no backend is connected.
///
/// Clearly separated from production auth logic per project guidelines.
/// Never stores passwords or secrets in SharedPreferences.
class MockAuthRepository implements AuthRepository {
  UserAccount? _currentUser;

  // In-memory mock credential store seeded with the design reference member.
  final Map<String, ({UserAccount user, String password})> _accounts = {
    '+966504829104': (
      user: const UserAccount(
        id: 'mock-member-1',
        fullName: 'Tariq Al-Mansoor',
        phoneNumber: '+966504829104',
        email: 'tariq.mansoor@university.edu',
        avatarAsset: AppAssets.avatarStudent,
      ),
      password: 'password123',
    ),
  };

  @override
  UserAccount? get currentUser => _currentUser;

  @override
  Future<UserAccount> signIn({
    required String phoneNumber,
    required String password,
    required bool rememberMe,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));

    final existing = _accounts[phoneNumber];
    if (existing != null) {
      if (existing.password != password) {
        throw const AppFailure(
          AppFailureCode.invalidCredentials,
          'Mock password mismatch',
        );
      }
      _currentUser = existing.user;
      return existing.user;
    }

    // In mock mode, allow signing in with any valid phone & 8+ char password
    // so reviewers can explore the full application flow immediately.
    if (password.length < 8) {
      throw const AppFailure(
        AppFailureCode.invalidCredentials,
        'Mock password too short',
      );
    }

    final user = UserAccount(
      id: 'mock-${DateTime.now().millisecondsSinceEpoch}',
      fullName: 'Tariq Al-Mansoor',
      phoneNumber: phoneNumber,
      avatarAsset: AppAssets.avatarStudent,
    );
    _accounts[phoneNumber] = (user: user, password: password);
    _currentUser = user;
    return user;
  }

  @override
  Future<UserAccount> register({
    required String fullName,
    required String phoneNumber,
    required String password,
    String? email,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));

    if (_accounts.containsKey(phoneNumber)) {
      throw const AppFailure(
        AppFailureCode.phoneAlreadyRegistered,
        'Phone already registered in mock store',
      );
    }

    final user = UserAccount(
      id: 'mock-${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName.trim(),
      phoneNumber: phoneNumber,
      email: email?.trim().isEmpty ?? true ? null : email?.trim(),
      avatarAsset: AppAssets.avatarStudent,
    );
    _accounts[phoneNumber] = (user: user, password: password);
    _currentUser = user;
    return user;
  }

  @override
  Future<void> signOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    _currentUser = null;
  }
}

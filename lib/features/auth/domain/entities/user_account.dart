/// Domain entity representing an authenticated university library member.
class UserAccount {
  const UserAccount({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
    this.email,
    this.avatarAsset,
  });

  final String id;
  final String fullName;
  final String phoneNumber;
  final String? email;
  final String? avatarAsset;
}

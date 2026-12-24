import '../models/library_member.dart';

/// Data source for the members page.
abstract interface class MembersService {
  /// Reads members with their borrowing activity. Throws [AppException] on
  /// failure.
  Future<List<LibraryMember>> getMembers();

  /// Creates a member when [member] has no id, otherwise updates it.
  Future<void> saveMember(LibraryMember member);

  /// Sets the account status of a member.
  Future<void> setStatus(String id, MemberStatus status);
}

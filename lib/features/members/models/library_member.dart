import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/utils/firestore_parsers.dart';

/// Member account status stored in Firestore.
enum MemberStatus { active, suspended }

extension MemberStatusX on MemberStatus {
  String get value => switch (this) {
    MemberStatus.active => ConstantsManager.memberStatusActive,
    MemberStatus.suspended => ConstantsManager.memberStatusSuspended,
  };

  /// Maps a stored status. A missing or unknown value counts as active so
  /// older member documents stay usable.
  static MemberStatus fromValue(dynamic raw) =>
      raw == ConstantsManager.memberStatusSuspended
      ? MemberStatus.suspended
      : MemberStatus.active;
}

/// One current loan shown in the member profile.
class MemberLoan {
  const MemberLoan({required this.bookTitle, this.dueDate});

  final String bookTitle;
  final DateTime? dueDate;
}

/// A member document from the `members` collection, with activity calculated
/// from the `borrowings` collection.
class LibraryMember {
  const LibraryMember({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.status,
    this.createdAt,
    this.loanCount = 0,
    this.fines = 0,
    this.currentLoans = const <MemberLoan>[],
  });

  final String id;
  final String name;
  final String email;
  final String phone;
  final MemberStatus status;
  final DateTime? createdAt;

  /// Number of borrowing records for this member.
  final int loanCount;

  /// Sum of late penalties for this member, in USD.
  final double fines;

  /// Loans with status `active` or `overdue`.
  final List<MemberLoan> currentLoans;

  bool get isActive => status == MemberStatus.active;

  int get currentLoanCount => currentLoans.length;

  factory LibraryMember.fromMap(String id, Map<String, dynamic> map) {
    return LibraryMember(
      id: id,
      name: FirestoreParsers.string(map['name']).trim(),
      email: FirestoreParsers.string(map['email']).trim(),
      phone: FirestoreParsers.string(map['phone']).trim(),
      status: MemberStatusX.fromValue(map['status']),
      createdAt: FirestoreParsers.date(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> map = <String, dynamic>{
      'name': name,
      'email': email,
      'phone': phone,
      'status': status.value,
    };
    if (createdAt != null) {
      map['createdAt'] = Timestamp.fromDate(createdAt!);
    }
    return map;
  }

  LibraryMember withActivity({
    required int loanCount,
    required double fines,
    required List<MemberLoan> currentLoans,
  }) {
    return LibraryMember(
      id: id,
      name: name,
      email: email,
      phone: phone,
      status: status,
      createdAt: createdAt,
      loanCount: loanCount,
      fines: fines,
      currentLoans: currentLoans,
    );
  }
}

/// Values typed in the add/edit member form.
class MemberInput {
  const MemberInput({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.status,
  });

  final String? id;
  final String name;
  final String email;
  final String phone;
  final MemberStatus status;
}

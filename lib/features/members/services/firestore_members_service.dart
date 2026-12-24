import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/models/borrowing_status.dart';
import '../../../core/utils/firestore_parsers.dart';
import '../models/library_member.dart';
import 'members_service.dart';

/// Firestore implementation of [MembersService].
class FirestoreMembersService implements MembersService {
  FirestoreMembersService(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _members =>
      _firestore.collection(ConstantsManager.membersCollection);

  CollectionReference<Map<String, dynamic>> get _borrowings =>
      _firestore.collection(ConstantsManager.borrowingsCollection);

  @override
  Future<List<LibraryMember>> getMembers() {
    return _guard(() async {
      final List<dynamic> results =
          await Future.wait<dynamic>(<Future<dynamic>>[
            _members.limit(ConstantsManager.membersScanLimit).get(),
            _borrowings.limit(ConstantsManager.borrowingsScanLimit).get(),
          ]);
      final QuerySnapshot<Map<String, dynamic>> memberSnapshot =
          results[0] as QuerySnapshot<Map<String, dynamic>>;
      final QuerySnapshot<Map<String, dynamic>> borrowingSnapshot =
          results[1] as QuerySnapshot<Map<String, dynamic>>;

      final Map<String, _MemberActivity> activity = <String, _MemberActivity>{};
      for (final QueryDocumentSnapshot<Map<String, dynamic>> doc
          in borrowingSnapshot.docs) {
        final Map<String, dynamic> data = doc.data();
        final String memberId = FirestoreParsers.string(
          data['memberId'],
        ).trim();
        if (memberId.isEmpty) {
          continue;
        }
        final _MemberActivity item = activity.putIfAbsent(
          memberId,
          _MemberActivity.new,
        );
        item.loanCount += 1;
        item.fines += FirestoreParsers.decimal(data['latePenalty']);
        final BorrowingStatus status = BorrowingStatusX.fromValue(
          data['status'],
        );
        if (status == BorrowingStatus.active ||
            status == BorrowingStatus.overdue) {
          item.currentLoans.add(
            MemberLoan(
              bookTitle: FirestoreParsers.string(data['bookTitle']).trim(),
              dueDate: FirestoreParsers.date(data['dueDate']),
            ),
          );
        }
      }

      final List<LibraryMember> members = <LibraryMember>[];
      for (final QueryDocumentSnapshot<Map<String, dynamic>> doc
          in memberSnapshot.docs) {
        final LibraryMember base = LibraryMember.fromMap(doc.id, doc.data());
        final _MemberActivity? item = activity[doc.id];
        members.add(
          base.withActivity(
            loanCount: item?.loanCount ?? 0,
            fines: item?.fines ?? 0,
            currentLoans: item?.currentLoans ?? const <MemberLoan>[],
          ),
        );
      }
      members.sort(
        (LibraryMember a, LibraryMember b) =>
            a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      );
      return members;
    });
  }

  @override
  Future<void> saveMember(LibraryMember member) {
    return _guard(() async {
      if (member.id.isEmpty) {
        final Map<String, dynamic> data = member.toMap();
        if (!data.containsKey('createdAt')) {
          data['createdAt'] = FieldValue.serverTimestamp();
        }
        await _members.add(data);
      } else {
        await _members
            .doc(member.id)
            .set(member.toMap(), SetOptions(merge: true));
      }
    });
  }

  @override
  Future<void> setStatus(String id, MemberStatus status) {
    return _guard(
      () => _members.doc(id).set(<String, dynamic>{
        'status': status.value,
      }, SetOptions(merge: true)),
    );
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FirebaseException catch (error) {
      throw AppException.fromFirebase(error);
    }
  }
}

class _MemberActivity {
  int loanCount = 0;
  double fines = 0;
  final List<MemberLoan> currentLoans = <MemberLoan>[];
}

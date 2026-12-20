import '../../domain/entities/borrowing_record.dart';

sealed class BorrowingsState {
  const BorrowingsState();
}

final class BorrowingsLoading extends BorrowingsState {
  const BorrowingsLoading();
}

final class BorrowingsLoaded extends BorrowingsState {
  const BorrowingsLoaded(this.records);

  final List<BorrowingRecord> records;
}

final class BorrowingsEmpty extends BorrowingsState {
  const BorrowingsEmpty();
}

final class BorrowingsFailure extends BorrowingsState {
  const BorrowingsFailure();
}

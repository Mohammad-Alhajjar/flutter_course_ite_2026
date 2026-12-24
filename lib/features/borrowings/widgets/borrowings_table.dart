import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/constants/constants_manager.dart';
import '../../../core/models/borrowing_status.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/text_styles.dart';
import '../../../shared/widgets/section_card.dart';
import '../../../shared/widgets/state_views.dart';
import '../../../shared/widgets/status_badge.dart';
import '../../../shared/widgets/table_scroll.dart';
import '../models/borrowing_record.dart';
import 'borrowing_ui_helpers.dart';

/// Card with status tabs and the borrowings table.
class BorrowingsTable extends StatelessWidget {
  const BorrowingsTable({
    super.key,
    required this.records,
    required this.tab,
    required this.pendingCount,
    required this.overdueCount,
    required this.selectedId,
    required this.busy,
    required this.onTabChanged,
    required this.onSelect,
    required this.onApprove,
    required this.onReject,
    required this.onReturn,
  });

  final List<BorrowingRecord> records;
  final BorrowingStatus tab;
  final int pendingCount;
  final int overdueCount;
  final String? selectedId;
  final bool busy;
  final ValueChanged<BorrowingStatus> onTabChanged;
  final ValueChanged<BorrowingRecord> onSelect;
  final ValueChanged<BorrowingRecord> onApprove;
  final ValueChanged<BorrowingRecord> onReject;
  final ValueChanged<BorrowingRecord> onReturn;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final TextStyle? headerStyle = theme.textTheme.labelSmall?.copyWith(
      color: scheme.onSurfaceVariant,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
    );

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              ConstantsManager.spaceXl,
              ConstantsManager.spaceMd,
              ConstantsManager.spaceXl,
              0,
            ),
            child: Wrap(
              spacing: ConstantsManager.spaceXl,
              runSpacing: ConstantsManager.spaceXs,
              children: <Widget>[
                _TabButton(
                  label: StringsManager.borrowingsTabPending.tr(
                    namedArgs: <String, String>{'count': '$pendingCount'},
                  ),
                  active: tab == BorrowingStatus.pending,
                  onTap: () => onTabChanged(BorrowingStatus.pending),
                ),
                _TabButton(
                  label: StringsManager.borrowingsTabActive.tr(),
                  active: tab == BorrowingStatus.active,
                  onTap: () => onTabChanged(BorrowingStatus.active),
                ),
                _TabButton(
                  label: StringsManager.borrowingsTabReturned.tr(),
                  active: tab == BorrowingStatus.returned,
                  onTap: () => onTabChanged(BorrowingStatus.returned),
                ),
                _TabButton(
                  label: StringsManager.borrowingsTabOverdue.tr(
                    namedArgs: <String, String>{'count': '$overdueCount'},
                  ),
                  active: tab == BorrowingStatus.overdue,
                  onTap: () => onTabChanged(BorrowingStatus.overdue),
                  danger: true,
                ),
              ],
            ),
          ),
          Divider(height: 1, color: scheme.outlineVariant),
          if (records.isEmpty)
            EmptyStateMessage(
              message: StringsManager.borrowingsEmpty.tr(),
              icon: Icons.assignment_return_outlined,
            )
          else
            TableScroll(
              minWidth: 980,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    color: scheme.surfaceContainerLow,
                    padding: const EdgeInsets.symmetric(
                      horizontal: ConstantsManager.spaceLg,
                      vertical: ConstantsManager.spaceMd,
                    ),
                    child: Row(
                      children: <Widget>[
                        _header(
                          2,
                          StringsManager.borrowingsColumnId.tr(),
                          headerStyle,
                        ),
                        _header(
                          2,
                          StringsManager.borrowingsColumnMember.tr(),
                          headerStyle,
                        ),
                        _header(
                          3,
                          StringsManager.borrowingsColumnBook.tr(),
                          headerStyle,
                        ),
                        _header(
                          3,
                          StringsManager.borrowingsColumnDue.tr(),
                          headerStyle,
                        ),
                        _header(
                          2,
                          StringsManager.borrowingsColumnFee.tr(),
                          headerStyle,
                          alignEnd: true,
                        ),
                        _header(
                          2,
                          StringsManager.borrowingsColumnStatus.tr(),
                          headerStyle,
                        ),
                        _header(
                          3,
                          StringsManager.borrowingsColumnActions.tr(),
                          headerStyle,
                          alignEnd: true,
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 1, color: scheme.outlineVariant),
                  for (int i = 0; i < records.length; i++) ...<Widget>[
                    _BorrowingRow(
                      record: records[i],
                      selected: records[i].id == selectedId,
                      busy: busy,
                      onSelect: () => onSelect(records[i]),
                      onApprove: () => onApprove(records[i]),
                      onReject: () => onReject(records[i]),
                      onReturn: () => onReturn(records[i]),
                    ),
                    if (i < records.length - 1)
                      Divider(height: 1, color: scheme.outlineVariant),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _header(
    int flex,
    String label,
    TextStyle? style, {
    bool alignEnd = false,
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(
          end: ConstantsManager.spaceMd,
        ),
        child: Text(
          label.toUpperCase(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: alignEnd ? TextAlign.end : TextAlign.start,
          style: style,
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.label,
    required this.active,
    required this.onTap,
    this.danger = false,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final Color activeColor = danger
        ? ColorsManager.errorText(scheme)
        : scheme.primary;
    final Color inactiveColor = danger
        ? ColorsManager.errorText(scheme)
        : scheme.onSurfaceVariant;

    return Semantics(
      button: true,
      selected: active,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.only(
            top: ConstantsManager.spaceSm,
            bottom: ConstantsManager.spaceMd,
          ),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: active ? activeColor : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: active ? activeColor : inactiveColor,
              fontWeight: active ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _BorrowingRow extends StatelessWidget {
  const _BorrowingRow({
    required this.record,
    required this.selected,
    required this.busy,
    required this.onSelect,
    required this.onApprove,
    required this.onReject,
    required this.onReturn,
  });

  final BorrowingRecord record;
  final bool selected;
  final bool busy;
  final VoidCallback onSelect;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  final VoidCallback onReturn;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final String dash = StringsManager.commonNotAvailable.tr();

    return Material(
      color: selected ? scheme.surfaceContainerLow : Colors.transparent,
      child: InkWell(
        onTap: onSelect,
        hoverColor: scheme.surfaceContainerLow,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: ConstantsManager.spaceLg,
            vertical: ConstantsManager.spaceMd,
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: ConstantsManager.spaceMd,
                  ),
                  child: Text(
                    record.id,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: scheme.onSurface)
                        .tabular,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: ConstantsManager.spaceMd,
                  ),
                  child: Text(
                    record.memberName.isEmpty ? dash : record.memberName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: ConstantsManager.spaceMd,
                  ),
                  child: Text(
                    record.bookTitle.isEmpty ? dash : record.bookTitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: ConstantsManager.spaceMd,
                  ),
                  child: Text(
                    borrowingDueSummary(record.dueDate, record.status),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(
                          color: borrowingDueColor(
                            theme,
                            record.dueDate,
                            record.status,
                          ),
                        )
                        .tabular,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: ConstantsManager.spaceMd,
                  ),
                  child: Text(
                    Formatters.currency(record.fee),
                    textAlign: TextAlign.end,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: scheme.onSurface)
                        .tabular,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: ConstantsManager.spaceMd,
                  ),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: StatusBadge(
                      label: borrowingStatusLabel(record.status),
                      tone: borrowingStatusTone(record.status),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: _actions(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _actions(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    switch (record.status) {
      case BorrowingStatus.pending:
        return Wrap(
          spacing: 6,
          runSpacing: 4,
          alignment: WrapAlignment.end,
          children: <Widget>[
            FilledButton(
              onPressed: busy ? null : onApprove,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                minimumSize: const Size(0, 30),
              ),
              child: Text(StringsManager.borrowingsActionApprove.tr()),
            ),
            OutlinedButton(
              onPressed: busy ? null : onReject,
              style: OutlinedButton.styleFrom(
                foregroundColor: ColorsManager.errorText(scheme),
                side: const BorderSide(color: ColorsManager.errorColor),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                minimumSize: const Size(0, 30),
              ),
              child: Text(StringsManager.borrowingsActionReject.tr()),
            ),
          ],
        );
      case BorrowingStatus.active:
        return OutlinedButton(
          onPressed: busy ? null : onReturn,
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            minimumSize: const Size(0, 30),
          ),
          child: Text(StringsManager.borrowingsActionConfirmReturn.tr()),
        );
      case BorrowingStatus.overdue:
        return FilledButton(
          onPressed: busy ? null : onReturn,
          style: FilledButton.styleFrom(
            backgroundColor: ColorsManager.errorColor,
            foregroundColor: ColorsManager.onErrorColor,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            minimumSize: const Size(0, 30),
          ),
          child: Text(StringsManager.borrowingsActionRegisterReturn.tr()),
        );
      case BorrowingStatus.returned:
        return Text(
          StringsManager.commonNotAvailable.tr(),
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
        );
    }
  }
}

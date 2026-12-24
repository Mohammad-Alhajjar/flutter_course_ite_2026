import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/text_styles.dart';
import '../../../shared/widgets/section_card.dart';
import '../../../shared/widgets/state_views.dart';
import '../../../shared/widgets/status_badge.dart';
import '../models/borrowing_record.dart';
import 'borrowing_ui_helpers.dart';

/// Borrowing details side panel with timeline.
class BorrowingDetailsPanel extends StatelessWidget {
  const BorrowingDetailsPanel({super.key, required this.record});

  final BorrowingRecord? record;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final BorrowingRecord? data = record;

    if (data == null) {
      return SectionCard(
        padding: const EdgeInsets.all(ConstantsManager.spaceXl),
        child: EmptyStateMessage(
          message: StringsManager.borrowingsEmpty.tr(),
          icon: Icons.receipt_long_outlined,
        ),
      );
    }

    final String dash = StringsManager.commonNotAvailable.tr();
    final String member = data.memberName.isEmpty ? dash : data.memberName;
    final String book = data.bookTitle.isEmpty ? dash : data.bookTitle;

    return SectionCard(
      padding: const EdgeInsets.all(ConstantsManager.spaceXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      data.id,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall
                          ?.copyWith(color: scheme.onSurfaceVariant)
                          .tabular,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      StringsManager.borrowingsDetailTitle.tr(),
                      style: theme.textTheme.titleLarge,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: ConstantsManager.spaceSm),
              StatusBadge(
                label: borrowingStatusLabel(data.status),
                tone: borrowingStatusTone(data.status),
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.spaceLg),
          Divider(height: 1, color: scheme.outlineVariant),
          const SizedBox(height: ConstantsManager.spaceLg),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: _field(
                  theme,
                  scheme,
                  StringsManager.borrowingsDetailMember.tr(),
                  member,
                  bold: true,
                ),
              ),
              const SizedBox(width: ConstantsManager.spaceMd),
              Expanded(
                child: _field(
                  theme,
                  scheme,
                  StringsManager.borrowingsDetailBook.tr(),
                  book,
                  bold: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.spaceMd),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: _field(
                  theme,
                  scheme,
                  StringsManager.borrowingsDetailBorrowDate.tr(),
                  data.borrowedAt == null
                      ? dash
                      : Formatters.date(data.borrowedAt!),
                  tabular: true,
                ),
              ),
              const SizedBox(width: ConstantsManager.spaceMd),
              Expanded(
                child: _field(
                  theme,
                  scheme,
                  StringsManager.borrowingsDetailExpectedReturn.tr(),
                  data.dueDate == null ? dash : Formatters.date(data.dueDate!),
                  tabular: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.spaceMd),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: _field(
                  theme,
                  scheme,
                  StringsManager.borrowingsDetailFee.tr(),
                  Formatters.currency(data.fee),
                  bold: true,
                  tabular: true,
                ),
              ),
              const SizedBox(width: ConstantsManager.spaceMd),
              Expanded(
                child: _field(
                  theme,
                  scheme,
                  StringsManager.borrowingsDetailPenalty.tr(),
                  Formatters.currency(data.latePenalty),
                  bold: true,
                  tabular: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.spaceLg),
          Divider(height: 1, color: scheme.outlineVariant),
          const SizedBox(height: ConstantsManager.spaceLg),
          Text(
            StringsManager.borrowingsTimelineTitle.tr(),
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: ConstantsManager.spaceSm),
          if (data.createdAt == null &&
              data.borrowedAt == null &&
              data.returnedAt == null)
            Text(
              StringsManager.borrowingsTimelineEmpty.tr(),
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            )
          else ...<Widget>[
            if (data.createdAt != null)
              _timelineRow(
                theme,
                scheme,
                StringsManager.borrowingsTimelineRequest.tr(),
                Formatters.dateTime(data.createdAt!),
              ),
            if (data.borrowedAt != null)
              _timelineRow(
                theme,
                scheme,
                StringsManager.borrowingsTimelineApproved.tr(),
                Formatters.dateTime(data.borrowedAt!),
              ),
            if (data.returnedAt != null)
              _timelineRow(
                theme,
                scheme,
                StringsManager.borrowingsTimelineReturned.tr(),
                Formatters.dateTime(data.returnedAt!),
              ),
          ],
        ],
      ),
    );
  }

  Widget _field(
    ThemeData theme,
    ColorScheme scheme,
    String label,
    String value, {
    bool bold = false,
    bool tabular = false,
  }) {
    TextStyle? style = theme.textTheme.bodySmall?.copyWith(
      color: scheme.onSurface,
      fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
    );
    if (tabular) {
      style = style?.tabular;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 2),
        Text(value, maxLines: 2, overflow: TextOverflow.ellipsis, style: style),
      ],
    );
  }

  Widget _timelineRow(
    ThemeData theme,
    ColorScheme scheme,
    String label,
    String time,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: ConstantsManager.spaceSm),
          Text(
            time,
            style: theme.textTheme.labelSmall
                ?.copyWith(color: scheme.onSurfaceVariant)
                .tabular,
          ),
        ],
      ),
    );
  }
}

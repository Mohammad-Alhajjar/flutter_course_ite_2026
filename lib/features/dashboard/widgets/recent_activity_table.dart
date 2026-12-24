import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/text_styles.dart';
import '../../../shared/widgets/section_card.dart';
import '../../../shared/widgets/status_badge.dart';
import '../models/activity_item.dart';

/// Recent circulation events. Renders as a table on wide screens and as a
/// compact list on narrow screens.
class RecentActivityTable extends StatelessWidget {
  const RecentActivityTable({
    super.key,
    required this.items,
    required this.onViewAll,
  });

  final List<ActivityItem> items;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return SectionCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              ConstantsManager.spaceXl,
              ConstantsManager.spaceLg,
              ConstantsManager.spaceXl,
              ConstantsManager.spaceLg,
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        StringsManager.activityTitle.tr(),
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        StringsManager.activitySubtitle.tr(),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: ConstantsManager.spaceSm),
                TextButton(
                  onPressed: onViewAll,
                  child: Text(StringsManager.activityViewAll.tr()),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: scheme.outlineVariant),
          if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.all(ConstantsManager.space2xl),
              child: Text(
                StringsManager.activityEmpty.tr(),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            )
          else
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                if (constraints.maxWidth >= 720) {
                  return _ActivityTable(items: items);
                }
                return _ActivityCompactList(items: items);
              },
            ),
        ],
      ),
    );
  }
}

class _ActivityTable extends StatelessWidget {
  const _ActivityTable({required this.items});

  final List<ActivityItem> items;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final TextStyle? headerStyle = theme.textTheme.labelSmall?.copyWith(
      color: scheme.onSurfaceVariant,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          color: scheme.surfaceContainerLow,
          padding: const EdgeInsets.symmetric(
            horizontal: ConstantsManager.spaceXl,
            vertical: ConstantsManager.spaceMd,
          ),
          child: Row(
            children: <Widget>[
              _headerCell(3, StringsManager.columnMember.tr(), headerStyle),
              _headerCell(2, StringsManager.columnActivity.tr(), headerStyle),
              _headerCell(4, StringsManager.columnBookTitle.tr(), headerStyle),
              _headerCell(2, StringsManager.columnDate.tr(), headerStyle),
              _headerCell(2, StringsManager.columnStatus.tr(), headerStyle),
            ],
          ),
        ),
        Divider(height: 1, color: scheme.outlineVariant),
        for (int i = 0; i < items.length; i++) ...<Widget>[
          _ActivityRow(item: items[i]),
          if (i < items.length - 1)
            Divider(height: 1, color: scheme.outlineVariant),
        ],
      ],
    );
  }

  Widget _headerCell(int flex, String label, TextStyle? style) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(
          end: ConstantsManager.spaceMd,
        ),
        child: Text(label.toUpperCase(), style: style),
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.item});

  final ActivityItem item;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: ConstantsManager.spaceXl,
        vertical: ConstantsManager.spaceMd,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(
                end: ConstantsManager.spaceMd,
              ),
              child: Text(
                item.memberName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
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
                _activityLabel(item.activityType),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(
                end: ConstantsManager.spaceMd,
              ),
              child: Text(
                item.bookTitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium,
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
                Formatters.date(item.date),
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: scheme.onSurfaceVariant)
                    .tabular,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: StatusBadge(
                label: _statusLabel(item.status),
                tone: _statusTone(item.status),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityCompactList extends StatelessWidget {
  const _ActivityCompactList({required this.items});

  final List<ActivityItem> items;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (int i = 0; i < items.length; i++) ...<Widget>[
          Padding(
            padding: const EdgeInsets.all(ConstantsManager.spaceLg),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        items[i].bookTitle.isEmpty ? '—' : items[i].bookTitle,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${items[i].memberName} • '
                        '${_activityLabel(items[i].activityType)}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        Formatters.date(items[i].date),
                        style: theme.textTheme.labelSmall
                            ?.copyWith(color: scheme.onSurfaceVariant)
                            .tabular,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: ConstantsManager.spaceSm),
                StatusBadge(
                  label: _statusLabel(items[i].status),
                  tone: _statusTone(items[i].status),
                ),
              ],
            ),
          ),
          if (i < items.length - 1)
            Divider(height: 1, color: scheme.outlineVariant),
        ],
      ],
    );
  }
}

String _activityLabel(ActivityType type) => switch (type) {
  ActivityType.borrowed => StringsManager.activityBorrowed.tr(),
  ActivityType.returned => StringsManager.activityReturned.tr(),
  ActivityType.requested => StringsManager.activityRequested.tr(),
  ActivityType.overdue => StringsManager.activityOverdue.tr(),
};

String _statusLabel(BorrowingStatus status) => switch (status) {
  BorrowingStatus.pending => StringsManager.statusPending.tr(),
  BorrowingStatus.active => StringsManager.statusActive.tr(),
  BorrowingStatus.returned => StringsManager.statusCompleted.tr(),
  BorrowingStatus.overdue => StringsManager.statusOverdue.tr(),
};

StatusTone _statusTone(BorrowingStatus status) => switch (status) {
  BorrowingStatus.pending => StatusTone.warning,
  BorrowingStatus.active => StatusTone.info,
  BorrowingStatus.returned => StatusTone.success,
  BorrowingStatus.overdue => StatusTone.error,
};

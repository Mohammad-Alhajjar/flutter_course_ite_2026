import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/text_styles.dart';
import '../../../shared/widgets/section_card.dart';
import '../../../shared/widgets/state_views.dart';
import '../../../shared/widgets/status_badge.dart';
import '../../../shared/widgets/table_scroll.dart';
import '../models/library_member.dart';

/// Members table with account status and suspend/activate action.
class MembersTable extends StatelessWidget {
  const MembersTable({
    super.key,
    required this.members,
    required this.selectedId,
    required this.busy,
    required this.onSelect,
    required this.onToggleStatus,
  });

  final List<LibraryMember> members;
  final String? selectedId;
  final bool busy;
  final ValueChanged<LibraryMember> onSelect;
  final ValueChanged<LibraryMember> onToggleStatus;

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
      child: members.isEmpty
          ? EmptyStateMessage(
              message: StringsManager.membersEmpty.tr(),
              icon: Icons.people_outline,
            )
          : TableScroll(
              minWidth: 820,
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
                          3,
                          StringsManager.membersColumnMember.tr(),
                          headerStyle,
                        ),
                        _header(
                          3,
                          StringsManager.membersColumnContact.tr(),
                          headerStyle,
                        ),
                        _header(
                          2,
                          StringsManager.membersColumnRegistered.tr(),
                          headerStyle,
                        ),
                        _header(
                          1,
                          StringsManager.membersColumnLoans.tr(),
                          headerStyle,
                          alignEnd: true,
                        ),
                        _header(
                          2,
                          StringsManager.membersColumnFines.tr(),
                          headerStyle,
                          alignEnd: true,
                        ),
                        _header(
                          2,
                          StringsManager.membersColumnStatus.tr(),
                          headerStyle,
                        ),
                        _header(
                          2,
                          StringsManager.membersColumnActions.tr(),
                          headerStyle,
                          alignEnd: true,
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 1, color: scheme.outlineVariant),
                  for (int i = 0; i < members.length; i++) ...<Widget>[
                    _MemberRow(
                      member: members[i],
                      selected: members[i].id == selectedId,
                      busy: busy,
                      onSelect: () => onSelect(members[i]),
                      onToggleStatus: () => onToggleStatus(members[i]),
                    ),
                    if (i < members.length - 1)
                      Divider(height: 1, color: scheme.outlineVariant),
                  ],
                ],
              ),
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

class _MemberRow extends StatelessWidget {
  const _MemberRow({
    required this.member,
    required this.selected,
    required this.busy,
    required this.onSelect,
    required this.onToggleStatus,
  });

  final LibraryMember member;
  final bool selected;
  final bool busy;
  final VoidCallback onSelect;
  final VoidCallback onToggleStatus;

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
                flex: 3,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: ConstantsManager.spaceMd,
                  ),
                  child: Row(
                    children: <Widget>[
                      _MemberAvatar(name: member.name, size: 36),
                      const SizedBox(width: ConstantsManager.spaceMd),
                      Expanded(
                        child: Text(
                          member.name.isEmpty ? dash : member.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: ConstantsManager.spaceMd,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        member.phone.isEmpty ? dash : member.phone,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: scheme.onSurface)
                            .tabular,
                      ),
                      if (member.email.isNotEmpty)
                        Text(
                          member.email,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                    ],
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
                    member.createdAt == null
                        ? dash
                        : Formatters.date(member.createdAt!),
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: scheme.onSurfaceVariant)
                        .tabular,
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: ConstantsManager.spaceMd,
                  ),
                  child: Text(
                    Formatters.integer(member.loanCount),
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
                  child: Text(
                    Formatters.currency(member.fines),
                    textAlign: TextAlign.end,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(
                          color: member.fines > 0
                              ? ColorsManager.errorText(scheme)
                              : scheme.onSurface,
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
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: StatusBadge(
                      label: member.isActive
                          ? StringsManager.membersStatusActive.tr()
                          : StringsManager.membersStatusSuspended.tr(),
                      tone: member.isActive
                          ? StatusTone.success
                          : StatusTone.error,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: _StatusButton(
                    active: member.isActive,
                    enabled: !busy,
                    onPressed: onToggleStatus,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MemberAvatar extends StatelessWidget {
  const _MemberAvatar({required this.name, required this.size});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    int hash = 0;
    for (final int unit in name.codeUnits) {
      hash = (hash * 31 + unit) & 0x7fffffff;
    }
    final List<Color> backgrounds = <Color>[
      scheme.primary,
      scheme.secondary,
      scheme.tertiary,
      ColorsManager.warmGold,
    ];
    final List<Color> foregrounds = <Color>[
      scheme.onPrimary,
      scheme.onSecondary,
      scheme.onTertiary,
      ColorsManager.onWarning,
    ];
    final int index = hash % backgrounds.length;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgrounds[index],
        shape: BoxShape.circle,
      ),
      child: Text(
        initialsOf(name),
        style:
            (size >= 44
                    ? theme.textTheme.titleMedium
                    : theme.textTheme.labelMedium)
                ?.copyWith(
                  color: foregrounds[index],
                  fontWeight: FontWeight.w600,
                ),
      ),
    );
  }
}

/// Small suspend/activate button used in rows and the profile panel.
class _StatusButton extends StatelessWidget {
  const _StatusButton({
    required this.active,
    required this.enabled,
    required this.onPressed,
  });

  final bool active;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    if (active) {
      return OutlinedButton(
        onPressed: enabled ? onPressed : null,
        style: OutlinedButton.styleFrom(
          foregroundColor: ColorsManager.errorText(scheme),
          side: BorderSide(color: ColorsManager.errorColor),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          minimumSize: const Size(0, 30),
        ),
        child: Text(StringsManager.membersActionSuspend.tr()),
      );
    }
    return FilledButton(
      onPressed: enabled ? onPressed : null,
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        minimumSize: const Size(0, 30),
      ),
      child: Text(StringsManager.membersActionActivate.tr()),
    );
  }
}

/// Avatar, status pill and suspend/activate button for the profile panel.
class MemberProfilePanel extends StatelessWidget {
  const MemberProfilePanel({
    super.key,
    required this.member,
    required this.busy,
    required this.onEdit,
    required this.onToggleStatus,
  });

  final LibraryMember? member;
  final bool busy;
  final VoidCallback onEdit;
  final VoidCallback onToggleStatus;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final LibraryMember? data = member;

    if (data == null) {
      return SectionCard(
        padding: const EdgeInsets.all(ConstantsManager.spaceXl),
        child: EmptyStateMessage(
          message: StringsManager.membersEmpty.tr(),
          icon: Icons.person_search_outlined,
        ),
      );
    }

    final String dash = StringsManager.commonNotAvailable.tr();
    final String contact = data.email.isNotEmpty ? data.email : data.phone;

    return SectionCard(
      padding: const EdgeInsets.all(ConstantsManager.spaceXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _MemberAvatar(name: data.name, size: 48),
              const SizedBox(width: ConstantsManager.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      data.name.isEmpty ? dash : data.name,
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      contact.isEmpty ? dash : contact,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: ConstantsManager.spaceSm),
              StatusBadge(
                label: data.isActive
                    ? StringsManager.membersStatusActive.tr()
                    : StringsManager.membersStatusSuspended.tr(),
                tone: data.isActive ? StatusTone.success : StatusTone.error,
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      StringsManager.membersProfileTotalBorrowings.tr(),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      Formatters.integer(data.loanCount),
                      style: theme.textTheme.titleLarge?.tabular,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      StringsManager.membersProfileOutstandingFees.tr(),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      Formatters.currency(data.fines),
                      style: theme.textTheme.titleLarge?.tabular,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.spaceLg),
          Text(
            StringsManager.membersProfileCurrentlyBorrowed.tr(
              namedArgs: <String, String>{'count': '${data.currentLoanCount}'},
            ),
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: ConstantsManager.spaceSm),
          if (data.currentLoans.isEmpty)
            Text(
              StringsManager.membersProfileNoCurrentLoans.tr(),
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            )
          else
            for (int i = 0; i < data.currentLoans.length; i++) ...<Widget>[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        data.currentLoans[i].bookTitle.isEmpty
                            ? dash
                            : data.currentLoans[i].bookTitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(width: ConstantsManager.spaceSm),
                    if (data.currentLoans[i].dueDate != null)
                      Text(
                        StringsManager.membersProfileDueDate.tr(
                          namedArgs: <String, String>{
                            'date': Formatters.shortDate(
                              data.currentLoans[i].dueDate!,
                            ),
                          },
                        ),
                        style: theme.textTheme.labelSmall
                            ?.copyWith(color: scheme.onSurfaceVariant)
                            .tabular,
                      ),
                  ],
                ),
              ),
              if (i < data.currentLoans.length - 1)
                Divider(height: 1, color: scheme.outlineVariant),
            ],
          const SizedBox(height: ConstantsManager.spaceLg),
          OutlinedButton.icon(
            onPressed: busy ? null : onEdit,
            icon: const Icon(Icons.edit_outlined, size: 16),
            label: Text(StringsManager.membersActionEditInfo.tr()),
          ),
          const SizedBox(height: ConstantsManager.spaceSm),
          if (data.isActive)
            FilledButton.icon(
              onPressed: busy ? null : onToggleStatus,
              style: FilledButton.styleFrom(
                backgroundColor: ColorsManager.errorColor,
                foregroundColor: ColorsManager.onErrorColor,
              ),
              icon: const Icon(Icons.block, size: 16),
              label: Text(StringsManager.membersActionSuspendAccount.tr()),
            )
          else
            FilledButton.icon(
              onPressed: busy ? null : onToggleStatus,
              icon: const Icon(Icons.check_circle_outline, size: 16),
              label: Text(StringsManager.membersActionActivateAccount.tr()),
            ),
        ],
      ),
    );
  }
}

/// Initials from a name: "Layla Hassan" -> "LH".
String initialsOf(String value) {
  final List<String> words = value
      .trim()
      .split(RegExp(r'\s+'))
      .where((String word) => word.isNotEmpty)
      .toList();
  if (words.isEmpty) {
    return '?';
  }
  if (words.length == 1) {
    final String word = words.first;
    return (word.length >= 2 ? word.substring(0, 2) : word).toUpperCase();
  }
  return '${words.first[0]}${words[1][0]}'.toUpperCase();
}

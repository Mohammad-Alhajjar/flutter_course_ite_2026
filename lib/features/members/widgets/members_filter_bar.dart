import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/text_styles.dart';
import '../../../shared/widgets/filter_dropdown.dart';
import '../../../shared/widgets/section_card.dart';
import '../models/library_member.dart';

/// Search, status and registration date filters for the members table.
class MembersFilterBar extends StatefulWidget {
  const MembersFilterBar({
    super.key,
    required this.searchQuery,
    required this.statusFilter,
    required this.registeredOn,
    required this.hasActiveFilters,
    required this.onSearchChanged,
    required this.onStatusChanged,
    required this.onDateChanged,
    required this.onClear,
  });

  final String searchQuery;
  final MemberStatus? statusFilter;
  final DateTime? registeredOn;
  final bool hasActiveFilters;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<MemberStatus?> onStatusChanged;
  final ValueChanged<DateTime?> onDateChanged;
  final VoidCallback onClear;

  @override
  State<MembersFilterBar> createState() => _MembersFilterBarState();
}

class _MembersFilterBarState extends State<MembersFilterBar> {
  late final TextEditingController _search;

  @override
  void initState() {
    super.initState();
    _search = TextEditingController(text: widget.searchQuery);
  }

  @override
  void didUpdateWidget(covariant MembersFilterBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.searchQuery != oldWidget.searchQuery &&
        widget.searchQuery != _search.text) {
      _search.text = widget.searchQuery;
    }
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: widget.registeredOn ?? now,
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) {
      widget.onDateChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final DateTime? date = widget.registeredOn;

    return SectionCard(
      padding: const EdgeInsets.all(ConstantsManager.spaceLg),
      child: Wrap(
        spacing: ConstantsManager.spaceMd,
        runSpacing: ConstantsManager.spaceSm,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 220, maxWidth: 360),
            child: TextField(
              controller: _search,
              textInputAction: TextInputAction.search,
              onChanged: widget.onSearchChanged,
              decoration: InputDecoration(
                hintText: StringsManager.membersSearchHint.tr(),
                prefixIcon: const Icon(Icons.search, size: 18),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 36,
                  minHeight: 36,
                ),
              ),
            ),
          ),
          FilterDropdown<MemberStatus?>(
            label: StringsManager.membersFilterStatusLabel.tr(),
            value: widget.statusFilter,
            maxWidth: 220,
            items: <DropdownMenuItem<MemberStatus?>>[
              DropdownMenuItem<MemberStatus?>(
                value: null,
                child: Text(StringsManager.membersFilterAllStatuses.tr()),
              ),
              DropdownMenuItem<MemberStatus?>(
                value: MemberStatus.active,
                child: Text(StringsManager.membersStatusActive.tr()),
              ),
              DropdownMenuItem<MemberStatus?>(
                value: MemberStatus.suspended,
                child: Text(StringsManager.membersStatusSuspended.tr()),
              ),
            ],
            onChanged: widget.onStatusChanged,
          ),
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                TextButton.icon(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.calendar_today_outlined, size: 16),
                  label: Text(
                    date == null
                        ? StringsManager.membersFilterDateHint.tr()
                        : Formatters.date(date),
                    style: theme.textTheme.bodySmall
                        ?.copyWith(
                          color: date == null
                              ? scheme.onSurfaceVariant
                              : scheme.onSurface,
                        )
                        .tabular,
                  ),
                ),
                if (date != null)
                  IconButton(
                    tooltip: StringsManager.membersFilterClearDate.tr(),
                    onPressed: () => widget.onDateChanged(null),
                    icon: const Icon(Icons.close, size: 16),
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints(
                      minWidth: 32,
                      minHeight: 32,
                    ),
                  ),
              ],
            ),
          ),
          TextButton(
            onPressed: widget.hasActiveFilters ? widget.onClear : null,
            child: Text(StringsManager.booksFilterClear.tr()),
          ),
        ],
      ),
    );
  }
}

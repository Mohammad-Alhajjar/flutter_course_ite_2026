import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/models/app_section.dart';
import '../../../shared/widgets/app_shell.dart';
import '../../../shared/widgets/confirm_dialog.dart';
import '../../../shared/widgets/page_container.dart';
import '../../../shared/widgets/page_heading.dart';
import '../../../shared/widgets/state_views.dart';
import '../../../shared/widgets/stat_grid.dart';
import '../../../shared/widgets/stat_tile.dart';
import '../models/library_member.dart';
import '../providers/members_provider.dart';
import '../services/members_service.dart';
import '../widgets/member_form_dialog.dart';
import '../widgets/members_filter_bar.dart';
import '../widgets/members_table.dart';

/// Members management page (View).
class MembersPage extends StatelessWidget {
  const MembersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<MembersProvider>(
      create: (BuildContext context) =>
          MembersProvider(context.read<MembersService>())..load(),
      child: const _MembersView(),
    );
  }
}

class _MembersView extends StatelessWidget {
  const _MembersView();

  @override
  Widget build(BuildContext context) {
    final MembersProvider provider = context.watch<MembersProvider>();

    final Widget body;
    if (!provider.hasLoaded && provider.isLoading) {
      body = LoadingView(message: StringsManager.statesLoadingGeneric.tr());
    } else if (!provider.hasLoaded && provider.error != null) {
      body = ErrorStateView(
        message: provider.error!.messageKey.tr(),
        onRetry: provider.retry,
      );
    } else {
      body = _MembersContent(provider: provider);
    }

    return AppShell(
      activeSection: AppSection.members,
      breadcrumbLabelKey: StringsManager.navMembers,
      body: body,
    );
  }
}

class _MembersContent extends StatelessWidget {
  const _MembersContent({required this.provider});

  final MembersProvider provider;

  void _showSnack(BuildContext context, String message) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _openForm(BuildContext context, {LibraryMember? member}) async {
    final MembersProvider provider = context.read<MembersProvider>();
    final bool? saved = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) =>
          MemberFormDialog(member: member, onSubmit: provider.saveMember),
    );
    if (saved == true && context.mounted) {
      _showSnack(context, StringsManager.membersMessageSaved.tr());
    }
  }

  Future<void> _toggleStatus(BuildContext context, LibraryMember member) async {
    final MembersProvider provider = context.read<MembersProvider>();
    final bool suspending = member.isActive;
    final bool confirmed = await showConfirmDialog(
      context,
      title:
          (suspending
                  ? StringsManager.membersConfirmSuspendTitle
                  : StringsManager.membersConfirmActivateTitle)
              .tr(),
      message:
          (suspending
                  ? StringsManager.membersConfirmSuspendMessage
                  : StringsManager.membersConfirmActivateMessage)
              .tr(),
      confirmLabel:
          (suspending
                  ? StringsManager.membersActionSuspendAccount
                  : StringsManager.membersActionActivateAccount)
              .tr(),
      destructive: suspending,
    );
    if (!confirmed || !context.mounted) {
      return;
    }
    final String? errorKey = await provider.toggleStatus(member);
    if (!context.mounted) {
      return;
    }
    _showSnack(
      context,
      errorKey == null
          ? StringsManager.membersMessageStatusUpdated.tr()
          : errorKey.tr(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final LibraryMember? selected = provider.selectedMember;

    return PageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (provider.isLoading) ...<Widget>[
            const ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(2)),
              child: LinearProgressIndicator(minHeight: 3),
            ),
            const SizedBox(height: ConstantsManager.spaceMd),
          ],
          if (provider.error != null) ...<Widget>[
            InlineErrorBanner(
              message: provider.error!.messageKey.tr(),
              onRetry: provider.retry,
            ),
            const SizedBox(height: ConstantsManager.spaceMd),
          ],
          PageHeading(
            titleKey: StringsManager.membersTitle,
            subtitleKey: StringsManager.membersSubtitle,
            actions: <Widget>[
              FilledButton.icon(
                onPressed: provider.isSaving ? null : () => _openForm(context),
                icon: const Icon(Icons.person_add_alt_1, size: 18),
                label: Text(StringsManager.membersAdd.tr()),
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.space2xl),
          StatGrid(
            children: <Widget>[
              StatTile(
                label: StringsManager.membersStatTotal.tr(),
                value: Formatters.integer(provider.totalMembers),
                icon: Icons.groups_outlined,
                iconBackground: scheme.secondaryContainer,
                iconForeground: scheme.primary,
              ),
              StatTile(
                label: StringsManager.membersStatActive.tr(),
                value: Formatters.integer(provider.activeMembers),
                icon: Icons.verified_user_outlined,
                iconBackground: ColorsManager.successContainer,
                iconForeground: ColorsManager.onSuccessContainer,
              ),
              StatTile(
                label: StringsManager.membersStatSuspended.tr(),
                value: Formatters.integer(provider.suspendedMembers),
                icon: Icons.block,
                iconBackground: ColorsManager.errorContainer,
                iconForeground: ColorsManager.onErrorContainer,
              ),
              StatTile(
                label: StringsManager.membersStatNewThisMonth.tr(),
                value: Formatters.integer(provider.newThisMonth),
                icon: Icons.person_add_alt_1_outlined,
                iconBackground: ColorsManager.infoContainer,
                iconForeground: ColorsManager.onInfoContainer,
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.space2xl),
          MembersFilterBar(
            searchQuery: provider.searchQuery,
            statusFilter: provider.statusFilter,
            registeredOn: provider.registeredOn,
            hasActiveFilters: provider.hasActiveFilters,
            onSearchChanged: provider.setSearch,
            onStatusChanged: provider.setStatusFilter,
            onDateChanged: provider.setRegisteredOn,
            onClear: provider.clearFilters,
          ),
          const SizedBox(height: ConstantsManager.spaceLg),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final Widget table = MembersTable(
                members: provider.filteredMembers,
                selectedId: selected?.id,
                busy: provider.isSaving,
                onSelect: (LibraryMember member) =>
                    provider.selectMember(member.id),
                onToggleStatus: (LibraryMember member) =>
                    _toggleStatus(context, member),
              );
              final Widget profile = MemberProfilePanel(
                member: selected,
                busy: provider.isSaving,
                onEdit: () {
                  if (selected != null) {
                    _openForm(context, member: selected);
                  }
                },
                onToggleStatus: () {
                  if (selected != null) {
                    _toggleStatus(context, selected);
                  }
                },
              );
              if (constraints.maxWidth >= 1100) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(flex: 8, child: table),
                    const SizedBox(width: ConstantsManager.space2xl),
                    Expanded(flex: 4, child: profile),
                  ],
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  table,
                  const SizedBox(height: ConstantsManager.space2xl),
                  profile,
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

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
import '../models/borrowing_record.dart';
import '../providers/borrowings_provider.dart';
import '../services/borrowings_service.dart';
import '../widgets/borrowing_details_panel.dart';
import '../widgets/borrowings_table.dart';

/// Borrowings and returns page (View).
class BorrowingsPage extends StatelessWidget {
  const BorrowingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<BorrowingsProvider>(
      create: (BuildContext context) =>
          BorrowingsProvider(context.read<BorrowingsService>())..load(),
      child: const _BorrowingsView(),
    );
  }
}

class _BorrowingsView extends StatelessWidget {
  const _BorrowingsView();

  @override
  Widget build(BuildContext context) {
    final BorrowingsProvider provider = context.watch<BorrowingsProvider>();

    final Widget body;
    if (!provider.hasLoaded && provider.isLoading) {
      body = LoadingView(message: StringsManager.statesLoadingGeneric.tr());
    } else if (!provider.hasLoaded && provider.error != null) {
      body = ErrorStateView(
        message: provider.error!.messageKey.tr(),
        onRetry: provider.retry,
      );
    } else {
      body = _BorrowingsContent(provider: provider);
    }

    return AppShell(
      activeSection: AppSection.borrowings,
      breadcrumbLabelKey: StringsManager.navBorrowings,
      body: body,
    );
  }
}

class _BorrowingsContent extends StatelessWidget {
  const _BorrowingsContent({required this.provider});

  final BorrowingsProvider provider;

  void _showSnack(BuildContext context, String message) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _approve(BuildContext context, BorrowingRecord record) async {
    final BorrowingsProvider provider = context.read<BorrowingsProvider>();
    final String dash = StringsManager.commonNotAvailable.tr();
    final bool confirmed = await showConfirmDialog(
      context,
      title: StringsManager.borrowingsConfirmApproveTitle.tr(),
      message: StringsManager.borrowingsConfirmApproveMessage.tr(
        namedArgs: <String, String>{
          'book': record.bookTitle.isEmpty ? dash : record.bookTitle,
          'member': record.memberName.isEmpty ? dash : record.memberName,
          'fee': Formatters.currency(record.fee),
        },
      ),
      confirmLabel: StringsManager.borrowingsActionApproveRequest.tr(),
    );
    if (!confirmed || !context.mounted) {
      return;
    }
    final String? errorKey = await provider.approve(record);
    if (!context.mounted) {
      return;
    }
    _showSnack(
      context,
      errorKey == null
          ? StringsManager.borrowingsMessageApproved.tr()
          : errorKey.tr(),
    );
  }

  Future<void> _reject(BuildContext context, BorrowingRecord record) async {
    final BorrowingsProvider provider = context.read<BorrowingsProvider>();
    final bool confirmed = await showConfirmDialog(
      context,
      title: StringsManager.borrowingsConfirmRejectTitle.tr(),
      message: StringsManager.borrowingsConfirmRejectMessage.tr(),
      confirmLabel: StringsManager.borrowingsActionRejectRequest.tr(),
      destructive: true,
    );
    if (!confirmed || !context.mounted) {
      return;
    }
    final String? errorKey = await provider.reject(record);
    if (!context.mounted) {
      return;
    }
    _showSnack(
      context,
      errorKey == null
          ? StringsManager.borrowingsMessageRejected.tr()
          : errorKey.tr(),
    );
  }

  Future<void> _return(BuildContext context, BorrowingRecord record) async {
    final BorrowingsProvider provider = context.read<BorrowingsProvider>();
    final String dash = StringsManager.commonNotAvailable.tr();
    final bool confirmed = await showConfirmDialog(
      context,
      title: StringsManager.borrowingsConfirmReturnTitle.tr(),
      message: StringsManager.borrowingsConfirmReturnMessage.tr(
        namedArgs: <String, String>{
          'book': record.bookTitle.isEmpty ? dash : record.bookTitle,
          'member': record.memberName.isEmpty ? dash : record.memberName,
        },
      ),
      confirmLabel: StringsManager.borrowingsActionRegisterReturn.tr(),
    );
    if (!confirmed || !context.mounted) {
      return;
    }
    final String? errorKey = await provider.registerReturn(record);
    if (!context.mounted) {
      return;
    }
    _showSnack(
      context,
      errorKey == null
          ? StringsManager.borrowingsMessageReturned.tr()
          : errorKey.tr(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final BorrowingRecord? selected = provider.selectedRecord;

    final Widget table = BorrowingsTable(
      records: provider.visibleRecords,
      tab: provider.tab,
      pendingCount: provider.pendingCount,
      overdueCount: provider.overdueCount,
      selectedId: selected?.id,
      busy: provider.isBusy,
      onTabChanged: provider.setTab,
      onSelect: (BorrowingRecord record) => provider.selectRecord(record.id),
      onApprove: (BorrowingRecord record) => _approve(context, record),
      onReject: (BorrowingRecord record) => _reject(context, record),
      onReturn: (BorrowingRecord record) => _return(context, record),
    );
    final Widget details = BorrowingDetailsPanel(record: selected);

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
          const PageHeading(
            titleKey: StringsManager.borrowingsTitle,
            subtitleKey: StringsManager.borrowingsSubtitle,
          ),
          const SizedBox(height: ConstantsManager.space2xl),
          StatGrid(
            children: <Widget>[
              StatTile(
                label: StringsManager.borrowingsStatPending.tr(),
                value: Formatters.integer(provider.pendingCount),
                icon: Icons.pending_actions_outlined,
                iconBackground: ColorsManager.warningContainer,
                iconForeground: ColorsManager.onWarningContainer,
              ),
              StatTile(
                label: StringsManager.borrowingsStatActive.tr(),
                value: Formatters.integer(provider.activeCount),
                icon: Icons.assignment_outlined,
                iconBackground: ColorsManager.infoContainer,
                iconForeground: ColorsManager.onInfoContainer,
              ),
              StatTile(
                label: StringsManager.borrowingsStatReturned.tr(),
                value: Formatters.integer(provider.returnedCount),
                icon: Icons.assignment_turned_in_outlined,
                iconBackground: ColorsManager.successContainer,
                iconForeground: ColorsManager.onSuccessContainer,
              ),
              StatTile(
                label: StringsManager.borrowingsStatOverdue.tr(),
                value: Formatters.integer(provider.overdueCount),
                icon: Icons.schedule,
                iconBackground: ColorsManager.errorContainer,
                iconForeground: ColorsManager.onErrorContainer,
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.space2xl),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              if (constraints.maxWidth >= 1100) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(flex: 8, child: table),
                    const SizedBox(width: ConstantsManager.space2xl),
                    Expanded(flex: 4, child: details),
                  ],
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  table,
                  const SizedBox(height: ConstantsManager.space2xl),
                  details,
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

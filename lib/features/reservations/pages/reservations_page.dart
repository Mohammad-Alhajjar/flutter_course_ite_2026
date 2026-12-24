import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:provider/provider.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/models/app_section.dart';
import '../../../shared/widgets/app_shell.dart';
import '../../../shared/widgets/page_container.dart';
import '../../../shared/widgets/page_heading.dart';
import '../../../shared/widgets/state_views.dart';
import '../../../shared/widgets/stat_grid.dart';
import '../../../shared/widgets/stat_tile.dart';
import '../models/payment_record.dart';
import '../models/reservation.dart';
import '../providers/reservations_provider.dart';
import '../services/reservations_service.dart';
import '../widgets/payments_table.dart';
import '../widgets/reservations_table.dart';

/// Reservations and payments page (View).
class ReservationsPage extends StatelessWidget {
  const ReservationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ReservationsProvider>(
      create: (BuildContext context) =>
          ReservationsProvider(context.read<ReservationsService>())..load(),
      child: const _ReservationsView(),
    );
  }
}

class _ReservationsView extends StatelessWidget {
  const _ReservationsView();

  @override
  Widget build(BuildContext context) {
    final ReservationsProvider provider = context.watch<ReservationsProvider>();

    final Widget body;
    if (!provider.hasLoaded && provider.isLoading) {
      body = LoadingView(message: StringsManager.statesLoadingGeneric.tr());
    } else if (!provider.hasLoaded && provider.error != null) {
      body = ErrorStateView(
        message: provider.error!.messageKey.tr(),
        onRetry: provider.retry,
      );
    } else {
      body = _ReservationsContent(provider: provider);
    }

    return AppShell(
      activeSection: AppSection.reservations,
      breadcrumbLabelKey: StringsManager.navReservations,
      body: body,
    );
  }
}

class _ReservationsContent extends StatelessWidget {
  const _ReservationsContent({required this.provider});

  final ReservationsProvider provider;

  void _showSnack(BuildContext context, String message) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _approve(BuildContext context, Reservation reservation) async {
    final String? errorKey = await provider.approveReservation(reservation);
    if (!context.mounted) {
      return;
    }
    _showSnack(
      context,
      errorKey == null
          ? StringsManager.reservationsMessageApproved.tr()
          : errorKey.tr(),
    );
  }

  Future<void> _complete(BuildContext context, Reservation reservation) async {
    final String? errorKey = await provider.completeReservation(reservation);
    if (!context.mounted) {
      return;
    }
    _showSnack(
      context,
      errorKey == null
          ? StringsManager.reservationsMessageCompleted.tr()
          : errorKey.tr(),
    );
  }

  String _csvCell(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }

  Future<void> _exportPayments(BuildContext context) async {
    final String header = <String>[
      StringsManager.paymentsColumnId.tr(),
      StringsManager.paymentsColumnMember.tr(),
      StringsManager.paymentsColumnType.tr(),
      StringsManager.paymentsColumnAmount.tr(),
      StringsManager.paymentsColumnMethod.tr(),
      StringsManager.paymentsColumnStatus.tr(),
    ].map(_csvCell).join(',');

    final List<String> lines = <String>[header];
    for (final PaymentRecord payment in provider.payments) {
      lines.add(
        <String>[
          payment.id,
          payment.memberName,
          paymentTypeLabel(payment.type),
          payment.amount.toStringAsFixed(2),
          payment.method,
          paymentStatusLabel(payment.status),
        ].map(_csvCell).join(','),
      );
    }

    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    String messageKey;
    try {
      await Clipboard.setData(ClipboardData(text: lines.join('\n')));
      messageKey = StringsManager.paymentsMessageExported;
    } catch (_) {
      messageKey = StringsManager.paymentsMessageExportFailed;
    }
    if (!context.mounted) {
      return;
    }
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(messageKey.tr())));
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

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
            titleKey: StringsManager.reservationsTitle,
            subtitleKey: StringsManager.reservationsSubtitle,
            actions: <Widget>[
              _SectionToggle(
                section: provider.section,
                onChanged: provider.setSection,
              ),
            ],
          ),
          const SizedBox(height: ConstantsManager.space2xl),
          if (provider.section == ReservationsSection.reservations) ...<Widget>[
            StatGrid(
              children: <Widget>[
                StatTile(
                  label: StringsManager.reservationsStatTotal.tr(),
                  value: Formatters.integer(provider.totalReservations),
                ),
                StatTile(
                  label: StringsManager.reservationsStatPending.tr(),
                  value: Formatters.integer(provider.pendingReservations),
                ),
                StatTile(
                  label: StringsManager.reservationsStatReady.tr(),
                  value: Formatters.integer(provider.readyReservations),
                  valueColor: ColorsManager.infoText(scheme),
                ),
                StatTile(
                  label: StringsManager.reservationsStatCancelled.tr(),
                  value: Formatters.integer(provider.cancelledReservations),
                ),
              ],
            ),
            const SizedBox(height: ConstantsManager.space2xl),
            ReservationsTable(
              reservations: provider.reservations,
              queuePositions: provider.queuePositions,
              busy: provider.isBusy,
              onApprove: (Reservation reservation) =>
                  _approve(context, reservation),
              onComplete: (Reservation reservation) =>
                  _complete(context, reservation),
            ),
          ] else ...<Widget>[
            StatGrid(
              children: <Widget>[
                StatTile(
                  label: StringsManager.paymentsStatTotalRevenue.tr(),
                  value: Formatters.currency(provider.totalRevenue),
                ),
                StatTile(
                  label: StringsManager.paymentsStatBorrowingFees.tr(),
                  value: Formatters.currency(provider.borrowingFees),
                ),
                StatTile(
                  label: StringsManager.paymentsStatLatePenalties.tr(),
                  value: Formatters.currency(provider.latePenalties),
                ),
                StatTile(
                  label: StringsManager.paymentsStatPending.tr(),
                  value: Formatters.currency(provider.pendingPayments),
                  valueColor: ColorsManager.warningText(scheme),
                ),
              ],
            ),
            const SizedBox(height: ConstantsManager.space2xl),
            PaymentsTable(
              payments: provider.payments,
              onExport: () => _exportPayments(context),
              onViewReceipt: (PaymentRecord payment) =>
                  showPaymentReceiptDialog(context, payment),
            ),
          ],
        ],
      ),
    );
  }
}

class _SectionToggle extends StatelessWidget {
  const _SectionToggle({required this.section, required this.onChanged});

  final ReservationsSection section;
  final ValueChanged<ReservationsSection> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _ToggleButton(
            label: StringsManager.reservationsTabReservations.tr(),
            active: section == ReservationsSection.reservations,
            onTap: () => onChanged(ReservationsSection.reservations),
          ),
          const SizedBox(width: 4),
          _ToggleButton(
            label: StringsManager.reservationsTabPayments.tr(),
            active: section == ReservationsSection.payments,
            onTap: () => onChanged(ReservationsSection.payments),
          ),
        ],
      ),
    );
  }
}

class _ToggleButton extends StatelessWidget {
  const _ToggleButton({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    return Semantics(
      button: true,
      selected: active,
      child: Material(
        color: active ? scheme.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Text(
              label,
              style: theme.textTheme.labelLarge?.copyWith(
                color: active ? scheme.onPrimary : scheme.onSurfaceVariant,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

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
import '../models/reservation.dart';

/// Book reservations queue table.
class ReservationsTable extends StatelessWidget {
  const ReservationsTable({
    super.key,
    required this.reservations,
    required this.queuePositions,
    required this.busy,
    required this.onApprove,
    required this.onComplete,
  });

  final List<Reservation> reservations;
  final Map<String, int> queuePositions;
  final bool busy;
  final ValueChanged<Reservation> onApprove;
  final ValueChanged<Reservation> onComplete;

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
            padding: const EdgeInsets.all(ConstantsManager.spaceXl),
            child: Text(
              StringsManager.reservationsQueueTitle.tr(),
              style: theme.textTheme.titleLarge,
            ),
          ),
          Divider(height: 1, color: scheme.outlineVariant),
          if (reservations.isEmpty)
            EmptyStateMessage(
              message: StringsManager.reservationsEmpty.tr(),
              icon: Icons.event_available_outlined,
            )
          else
            TableScroll(
              minWidth: 900,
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
                          StringsManager.reservationsColumnId.tr(),
                          headerStyle,
                        ),
                        _header(
                          2,
                          StringsManager.reservationsColumnMember.tr(),
                          headerStyle,
                        ),
                        _header(
                          3,
                          StringsManager.reservationsColumnBook.tr(),
                          headerStyle,
                        ),
                        _header(
                          2,
                          StringsManager.reservationsColumnExpires.tr(),
                          headerStyle,
                        ),
                        _header(
                          1,
                          StringsManager.reservationsColumnQueue.tr(),
                          headerStyle,
                          alignEnd: true,
                        ),
                        _header(
                          2,
                          StringsManager.reservationsColumnStatus.tr(),
                          headerStyle,
                        ),
                        _header(
                          3,
                          StringsManager.reservationsColumnActions.tr(),
                          headerStyle,
                          alignEnd: true,
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 1, color: scheme.outlineVariant),
                  for (int i = 0; i < reservations.length; i++) ...<Widget>[
                    _ReservationRow(
                      reservation: reservations[i],
                      queuePosition: queuePositions[reservations[i].id],
                      busy: busy,
                      onApprove: () => onApprove(reservations[i]),
                      onComplete: () => onComplete(reservations[i]),
                    ),
                    if (i < reservations.length - 1)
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

class _ReservationRow extends StatelessWidget {
  const _ReservationRow({
    required this.reservation,
    required this.queuePosition,
    required this.busy,
    required this.onApprove,
    required this.onComplete,
  });

  final Reservation reservation;
  final int? queuePosition;
  final bool busy;
  final VoidCallback onApprove;
  final VoidCallback onComplete;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final String dash = StringsManager.commonNotAvailable.tr();
    final bool open =
        reservation.status == ReservationStatus.pending ||
        reservation.status == ReservationStatus.ready;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: ConstantsManager.spaceLg,
        vertical: ConstantsManager.spaceMd,
      ),
      child: Row(
        children: <Widget>[
          _cell(
            flex: 3,
            child: Text(
              reservation.id,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: scheme.onSurface)
                  .tabular,
            ),
          ),
          _cell(
            flex: 2,
            child: Text(
              reservation.memberName.isEmpty ? dash : reservation.memberName,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          _cell(
            flex: 3,
            child: Text(
              reservation.bookTitle.isEmpty ? dash : reservation.bookTitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurface,
              ),
            ),
          ),
          _cell(
            flex: 2,
            child: Text(
              reservation.expiresAt == null
                  ? dash
                  : Formatters.date(reservation.expiresAt!),
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: scheme.onSurfaceVariant)
                  .tabular,
            ),
          ),
          _cell(
            flex: 1,
            alignEnd: true,
            child: Text(
              open && queuePosition != null ? '#$queuePosition' : dash,
              textAlign: TextAlign.end,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: scheme.onSurface)
                  .tabular,
            ),
          ),
          _cell(
            flex: 2,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: StatusBadge(
                label: reservationStatusLabel(reservation.status),
                tone: reservationStatusTone(reservation.status),
              ),
            ),
          ),
          _cell(flex: 3, alignEnd: true, child: _action(context)),
        ],
      ),
    );
  }

  Widget _cell({
    required int flex,
    required Widget child,
    bool alignEnd = false,
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(
          end: ConstantsManager.spaceMd,
        ),
        child: child,
      ),
    );
  }

  Widget _action(BuildContext context) {
    switch (reservation.status) {
      case ReservationStatus.ready:
        return FilledButton(
          onPressed: busy ? null : onComplete,
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            minimumSize: const Size(0, 30),
          ),
          child: Text(StringsManager.reservationsActionComplete.tr()),
        );
      case ReservationStatus.pending:
        return OutlinedButton(
          onPressed: busy ? null : onApprove,
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            minimumSize: const Size(0, 30),
          ),
          child: Text(StringsManager.reservationsActionApprove.tr()),
        );
      case ReservationStatus.completed:
      case ReservationStatus.cancelled:
        return Align(
          alignment: AlignmentDirectional.centerEnd,
          child: Text(
            StringsManager.commonNotAvailable.tr(),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        );
    }
  }
}

/// Translated label for a reservation status.
String reservationStatusLabel(ReservationStatus status) => switch (status) {
  ReservationStatus.pending => StringsManager.reservationsStatusPending.tr(),
  ReservationStatus.ready => StringsManager.reservationsStatusReady.tr(),
  ReservationStatus.completed =>
    StringsManager.reservationsStatusCompleted.tr(),
  ReservationStatus.cancelled =>
    StringsManager.reservationsStatusCancelled.tr(),
};

/// Badge tone for a reservation status.
StatusTone reservationStatusTone(ReservationStatus status) => switch (status) {
  ReservationStatus.pending => StatusTone.warning,
  ReservationStatus.ready => StatusTone.info,
  ReservationStatus.completed => StatusTone.success,
  ReservationStatus.cancelled => StatusTone.neutral,
};

/// Keeps the unused color helper import referenced for status accents.
Color reservationStatusColor(ColorScheme scheme, ReservationStatus status) =>
    switch (status) {
      ReservationStatus.pending => ColorsManager.warningText(scheme),
      ReservationStatus.ready => ColorsManager.infoText(scheme),
      ReservationStatus.completed => ColorsManager.successText(scheme),
      ReservationStatus.cancelled => scheme.onSurfaceVariant,
    };

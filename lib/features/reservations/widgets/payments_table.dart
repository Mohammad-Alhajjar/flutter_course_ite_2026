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
import '../models/payment_record.dart';

/// Payment management table with export and receipt actions.
class PaymentsTable extends StatelessWidget {
  const PaymentsTable({
    super.key,
    required this.payments,
    required this.onExport,
    required this.onViewReceipt,
  });

  final List<PaymentRecord> payments;
  final VoidCallback onExport;
  final ValueChanged<PaymentRecord> onViewReceipt;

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
            child: Wrap(
              spacing: ConstantsManager.spaceMd,
              runSpacing: ConstantsManager.spaceSm,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                Text(
                  StringsManager.paymentsTitle.tr(),
                  style: theme.textTheme.titleLarge,
                ),
                OutlinedButton.icon(
                  onPressed: onExport,
                  icon: const Icon(Icons.download_outlined, size: 16),
                  label: Text(StringsManager.paymentsExport.tr()),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: scheme.outlineVariant),
          if (payments.isEmpty)
            EmptyStateMessage(
              message: StringsManager.paymentsEmpty.tr(),
              icon: Icons.payments_outlined,
            )
          else
            TableScroll(
              minWidth: 960,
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
                          StringsManager.paymentsColumnId.tr(),
                          headerStyle,
                        ),
                        _header(
                          2,
                          StringsManager.paymentsColumnMember.tr(),
                          headerStyle,
                        ),
                        _header(
                          3,
                          StringsManager.paymentsColumnType.tr(),
                          headerStyle,
                        ),
                        _header(
                          2,
                          StringsManager.paymentsColumnAmount.tr(),
                          headerStyle,
                          alignEnd: true,
                        ),
                        _header(
                          2,
                          StringsManager.paymentsColumnMethod.tr(),
                          headerStyle,
                        ),
                        _header(
                          2,
                          StringsManager.paymentsColumnStatus.tr(),
                          headerStyle,
                        ),
                        _header(
                          2,
                          StringsManager.paymentsColumnReceipt.tr(),
                          headerStyle,
                          alignEnd: true,
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 1, color: scheme.outlineVariant),
                  for (int i = 0; i < payments.length; i++) ...<Widget>[
                    _PaymentRow(
                      payment: payments[i],
                      onViewReceipt: () => onViewReceipt(payments[i]),
                    ),
                    if (i < payments.length - 1)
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

class _PaymentRow extends StatelessWidget {
  const _PaymentRow({required this.payment, required this.onViewReceipt});

  final PaymentRecord payment;
  final VoidCallback onViewReceipt;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final String dash = StringsManager.commonNotAvailable.tr();

    return Padding(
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
              child: Text(
                payment.id,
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
                payment.memberName.isEmpty ? dash : payment.memberName,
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
                paymentTypeLabel(payment.type),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurface,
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
                Formatters.currency(payment.amount),
                textAlign: TextAlign.end,
                style: theme.textTheme.bodySmall
                    ?.copyWith(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w600,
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
                payment.method.isEmpty ? dash : payment.method,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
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
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: StatusBadge(
                  label: paymentStatusLabel(payment.status),
                  tone: paymentStatusTone(payment.status),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: _receipt(context, scheme),
            ),
          ),
        ],
      ),
    );
  }

  Widget _receipt(BuildContext context, ColorScheme scheme) {
    final ThemeData theme = Theme.of(context);
    switch (payment.status) {
      case PaymentStatus.paid:
        return TextButton(
          onPressed: onViewReceipt,
          child: Text(StringsManager.paymentsReceiptView.tr()),
        );
      case PaymentStatus.pending:
        return Text(
          StringsManager.paymentsReceiptAwaiting.tr(),
          maxLines: 2,
          textAlign: TextAlign.end,
          style: theme.textTheme.labelSmall?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        );
      case PaymentStatus.failed:
        return Text(
          StringsManager.paymentsReceiptDeclined.tr(),
          style: theme.textTheme.labelSmall?.copyWith(
            color: ColorsManager.errorText(scheme),
          ),
        );
    }
  }
}

/// Shows the receipt of one payment.
Future<void> showPaymentReceiptDialog(
  BuildContext context,
  PaymentRecord payment,
) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext dialogContext) {
      final ThemeData theme = Theme.of(dialogContext);
      final ColorScheme scheme = theme.colorScheme;
      final String dash = StringsManager.commonNotAvailable.tr();
      return AlertDialog(
        title: Text(
          StringsManager.paymentsReceiptTitle.tr(
            namedArgs: <String, String>{'id': payment.id},
          ),
        ),
        content: SizedBox(
          width: 380,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _row(
                theme,
                scheme,
                StringsManager.paymentsReceiptMember.tr(),
                payment.memberName.isEmpty ? dash : payment.memberName,
              ),
              _row(
                theme,
                scheme,
                StringsManager.paymentsReceiptBook.tr(),
                payment.bookTitle.isEmpty ? dash : payment.bookTitle,
              ),
              _row(
                theme,
                scheme,
                StringsManager.paymentsReceiptType.tr(),
                paymentTypeLabel(payment.type),
              ),
              _row(
                theme,
                scheme,
                StringsManager.paymentsReceiptAmount.tr(),
                Formatters.currency(payment.amount),
                strong: true,
              ),
            ],
          ),
        ),
        actions: <Widget>[
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(StringsManager.commonClose.tr()),
          ),
        ],
      );
    },
  );
}

Widget _row(
  ThemeData theme,
  ColorScheme scheme,
  String label,
  String value, {
  bool strong = false,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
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
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: strong
                ? theme.textTheme.titleMedium?.tabular
                : theme.textTheme.bodySmall?.copyWith(color: scheme.onSurface),
          ),
        ),
      ],
    ),
  );
}

/// Translated label for a payment type.
String paymentTypeLabel(PaymentType type) => switch (type) {
  PaymentType.borrowingFee => StringsManager.paymentsTypeBorrowingFee.tr(),
  PaymentType.latePenalty => StringsManager.paymentsTypeLatePenalty.tr(),
  PaymentType.other => StringsManager.paymentsTypeOther.tr(),
};

/// Translated label for a payment status.
String paymentStatusLabel(PaymentStatus status) => switch (status) {
  PaymentStatus.paid => StringsManager.paymentsStatusPaid.tr(),
  PaymentStatus.pending => StringsManager.paymentsStatusPending.tr(),
  PaymentStatus.failed => StringsManager.paymentsStatusFailed.tr(),
};

/// Badge tone for a payment status.
StatusTone paymentStatusTone(PaymentStatus status) => switch (status) {
  PaymentStatus.paid => StatusTone.success,
  PaymentStatus.pending => StatusTone.warning,
  PaymentStatus.failed => StatusTone.error,
};

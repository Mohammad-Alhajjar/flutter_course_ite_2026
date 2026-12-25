import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../core/i18n/local_keys.dart';
import '../core/resources/app_sizes.dart';

class ProductInfoRow extends StatelessWidget {
  const ProductInfoRow({super.key, required this.label, this.value});

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSizes.paddingVertical4,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: AppSizes.infoLabelWidth,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Expanded(
            child: Text(
              value ?? LocalKeys.emptyValue.tr(),
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: AppSizes.fontWeightMedium,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

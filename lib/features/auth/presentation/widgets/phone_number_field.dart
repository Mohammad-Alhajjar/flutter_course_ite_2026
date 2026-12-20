import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/utils/validators.dart';

/// Reusable country-code dropdown + phone number field that stays LTR in Arabic.
class PhoneNumberField extends StatelessWidget {
  const PhoneNumberField({
    super.key,
    required this.controller,
    required this.countryCode,
    required this.onCountryCodeChanged,
    this.validator,
  });

  final TextEditingController controller;
  final String countryCode;
  final ValueChanged<String> onCountryCodeChanged;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.phoneNumberLabel,
          style: theme.textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: AppTokens.spaceXs),
        Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 96,
                child: DropdownButtonFormField<String>(
                  initialValue: countryCode,
                  isExpanded: true,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppTokens.space3,
                      vertical: AppTokens.space3,
                    ),
                    hintText: l10n.countryCodeLabel,
                  ),
                  items: Validators.supportedCountryCodes
                      .map(
                        (code) => DropdownMenuItem<String>(
                          value: code,
                          child: Text(code),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      onCountryCodeChanged(value);
                    }
                  },
                ),
              ),
              const SizedBox(width: AppTokens.spaceSm),
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.phone,
                  autofillHints: const [AutofillHints.telephoneNumberNational],
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[\d\s]')),
                  ],
                  decoration: InputDecoration(
                    hintText: l10n.phoneNumberHint,
                    prefixIcon: const Icon(Icons.phone_android_rounded),
                  ),
                  validator: validator,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../core/constants/constants_manager.dart';

/// Page title, subtitle and optional action buttons.
class PageHeading extends StatelessWidget {
  const PageHeading({
    super.key,
    required this.titleKey,
    required this.subtitleKey,
    this.actions = const <Widget>[],
  });

  final String titleKey;
  final String subtitleKey;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return Wrap(
      spacing: ConstantsManager.spaceLg,
      runSpacing: ConstantsManager.spaceMd,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: <Widget>[
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(titleKey.tr(), style: theme.textTheme.headlineLarge),
              const SizedBox(height: ConstantsManager.spaceXs),
              Text(
                subtitleKey.tr(),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        if (actions.isNotEmpty)
          Wrap(
            spacing: ConstantsManager.spaceMd,
            runSpacing: ConstantsManager.spaceSm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: actions,
          ),
      ],
    );
  }
}

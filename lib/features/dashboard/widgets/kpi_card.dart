import 'package:flutter/material.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/utils/text_styles.dart';

/// One statistic card: label, icon and main value with an optional note line.
class KpiCard extends StatelessWidget {
  const KpiCard({
    super.key,
    required this.icon,
    required this.iconBackground,
    required this.iconForeground,
    required this.label,
    required this.value,
    required this.secondaryColor,
    this.secondary,
    this.detail,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconForeground;
  final String label;
  final String value;

  /// Accent-colored note, for example "18 pending".
  final String? secondary;

  /// Color used for [secondary].
  final Color secondaryColor;

  /// Neutral note, for example "fees & fines".
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(ConstantsManager.spaceLg),
        child: MergeSemantics(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Text(
                      label,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  const SizedBox(width: ConstantsManager.spaceSm),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: iconBackground,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(icon, size: 18, color: iconForeground),
                  ),
                ],
              ),
              const SizedBox(height: ConstantsManager.spaceMd),
              Text(value, style: theme.textTheme.headlineMedium?.tabular),
              if (secondary != null || detail != null) ...<Widget>[
                const SizedBox(height: ConstantsManager.spaceXs),
                Wrap(
                  spacing: 6,
                  runSpacing: 2,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    if (secondary != null)
                      Text(
                        secondary!,
                        style: theme.textTheme.labelSmall
                            ?.copyWith(color: secondaryColor)
                            .tabular,
                      ),
                    if (detail != null)
                      Text(
                        detail!,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

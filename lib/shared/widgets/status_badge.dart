import 'package:flutter/material.dart';

import '../../core/colors/colors_manager.dart';

/// Semantic tone of a [StatusBadge].
enum StatusTone { info, success, warning, error, neutral }

/// Pill-shaped status label. Text is always present, so color is never the
/// only indicator.
class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.label, required this.tone});

  final String label;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    final (Color background, Color foreground) = switch (tone) {
      StatusTone.success => (
        ColorsManager.successContainer,
        ColorsManager.onSuccessContainer,
      ),
      StatusTone.warning => (
        ColorsManager.warningContainer,
        ColorsManager.onWarningContainer,
      ),
      StatusTone.error => (
        ColorsManager.errorContainer,
        ColorsManager.onErrorContainer,
      ),
      StatusTone.info => (
        ColorsManager.infoContainer,
        ColorsManager.onInfoContainer,
      ),
      StatusTone.neutral => (scheme.surfaceContainer, scheme.onSurfaceVariant),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.labelSmall?.copyWith(
          color: foreground,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

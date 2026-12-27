import 'package:flutter/material.dart';

import '../core/resources/app_sizes.dart';

class IconAction extends StatelessWidget {
  const IconAction({
    super.key,
    required this.icon,
    required this.color,
    required this.background,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final Color background;
  final String tooltip;
  final VoidCallback onTap;

  /// Builds a rounded icon button with a tooltip.
  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: background,
        borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
          child: SizedBox(
            width: AppSizes.actionButton,
            height: AppSizes.actionButton,
            child: Icon(icon, size: 21, color: color),
          ),
        ),
      ),
    );
  }
}

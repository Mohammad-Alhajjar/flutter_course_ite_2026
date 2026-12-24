import 'package:flutter/material.dart';

import '../../core/constants/constants_manager.dart';

/// Lays out statistic cards in equal-width columns that wrap on narrow
/// screens.
class StatGrid extends StatelessWidget {
  const StatGrid({super.key, required this.children, this.minItemWidth = 190});

  final List<Widget> children;
  final double minItemWidth;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) {
      return const SizedBox.shrink();
    }
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        const double spacing = ConstantsManager.spaceLg;
        final double width = constraints.maxWidth;
        int columns = ((width + spacing) / (minItemWidth + spacing))
            .floor()
            .clamp(1, children.length);
        final double itemWidth = (width - spacing * (columns - 1)) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: <Widget>[
            for (final Widget child in children)
              SizedBox(width: itemWidth, child: child),
          ],
        );
      },
    );
  }
}

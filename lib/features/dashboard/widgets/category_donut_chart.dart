import 'dart:math' as math;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/text_styles.dart';
import '../models/category_share.dart';

/// Donut chart with a legend that shows each category's share.
class CategoryDonutChart extends StatelessWidget {
  const CategoryDonutChart({super.key, required this.shares});

  final List<CategoryShare> shares;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final int total = shares.fold<int>(
      0,
      (int sum, CategoryShare share) => sum + share.bookCount,
    );
    final List<Color> palette = ColorsManager.chartPalette(scheme);

    return Semantics(
      label: StringsManager.chartCategoriesSemantics.tr(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(
            width: 152,
            height: 152,
            child: Stack(
              alignment: Alignment.center,
              children: <Widget>[
                Positioned.fill(
                  child: CustomPaint(
                    painter: _DonutPainter(
                      shares: shares,
                      total: total,
                      trackColor: scheme.surfaceContainer,
                      palette: palette,
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      Formatters.compact(total),
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700)
                          .tabular,
                    ),
                    Text(
                      StringsManager.chartTitles.tr(),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (total == 0 || shares.isEmpty)
            Text(
              StringsManager.chartCategoriesEmpty.tr(),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            )
          else
            Wrap(
              spacing: 12,
              runSpacing: 6,
              alignment: WrapAlignment.center,
              children: <Widget>[
                for (int i = 0; i < shares.length; i++)
                  _LegendItem(
                    color: palette[i % palette.length],
                    label: _legendLabel(shares[i], total),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  String _legendLabel(CategoryShare share, int total) {
    final String name = share.isOther
        ? StringsManager.chartCategoryOther.tr()
        : share.name;
    final int percent = total == 0
        ? 0
        : (share.bookCount / total * 100).round();
    return '$name ($percent%)';
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}

class _DonutPainter extends CustomPainter {
  _DonutPainter({
    required this.shares,
    required this.total,
    required this.trackColor,
    required this.palette,
  });

  static const double _strokeWidth = 18;

  final List<CategoryShare> shares;
  final int total;
  final Color trackColor;
  final List<Color> palette;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = size.center(Offset.zero);
    final double radius =
        math.min(size.width, size.height) / 2 - _strokeWidth / 2;
    final Rect rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = _strokeWidth,
    );

    if (total <= 0 || shares.isEmpty) {
      return;
    }

    double startAngle = -math.pi / 2;
    for (int i = 0; i < shares.length; i++) {
      final double sweep = math.pi * 2 * shares[i].bookCount / total;
      if (sweep <= 0) {
        continue;
      }
      canvas.drawArc(
        rect,
        startAngle,
        sweep,
        false,
        Paint()
          ..color = palette[i % palette.length]
          ..style = PaintingStyle.stroke
          ..strokeWidth = _strokeWidth
          ..strokeCap = StrokeCap.butt,
      );
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) {
    if (oldDelegate.total != total ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.shares.length != shares.length ||
        oldDelegate.palette.length != palette.length) {
      return true;
    }
    for (int i = 0; i < shares.length; i++) {
      if (oldDelegate.shares[i].bookCount != shares[i].bookCount ||
          oldDelegate.shares[i].name != shares[i].name) {
        return true;
      }
    }
    return false;
  }
}

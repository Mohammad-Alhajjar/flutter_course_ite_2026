import 'dart:math' as math;

import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../models/monthly_stat.dart';

/// Monthly revenue line chart drawn with a [CustomPainter].
class RevenueLineChart extends StatelessWidget {
  const RevenueLineChart({super.key, required this.stats});

  final List<MonthlyStat> stats;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return Semantics(
      label: StringsManager.chartRevenueSemantics.tr(),
      child: ExcludeSemantics(
        child: SizedBox(
          height: 208,
          width: double.infinity,
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: CustomPaint(
              painter: _RevenueLinePainter(
                stats: stats,
                gridColor: scheme.outlineVariant,
                labelColor: scheme.onSurfaceVariant,
                labelStyle:
                    theme.textTheme.labelSmall ?? const TextStyle(fontSize: 12),
                lineColor: ColorsManager.warmGold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RevenueLinePainter extends CustomPainter {
  _RevenueLinePainter({
    required this.stats,
    required this.gridColor,
    required this.labelColor,
    required this.labelStyle,
    required this.lineColor,
  });

  static const double _left = 48;
  static const double _right = 12;
  static const double _top = 10;
  static const double _bottom = 28;

  final List<MonthlyStat> stats;
  final Color gridColor;
  final Color labelColor;
  final TextStyle labelStyle;
  final Color lineColor;

  @override
  void paint(Canvas canvas, Size size) {
    final double chartWidth = math.max(size.width - _left - _right, 1);
    final double chartHeight = math.max(size.height - _top - _bottom, 1);
    final double maxValue = stats.fold<double>(
      0,
      (double current, MonthlyStat stat) => math.max(current, stat.value),
    );
    final double niceMax = _niceCeil(maxValue);
    final Paint gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;
    final TextStyle style = labelStyle.copyWith(color: labelColor);

    const int intervals = 3;
    for (int i = 0; i <= intervals; i++) {
      final double value = niceMax * i / intervals;
      final double y = _top + chartHeight * (1 - value / niceMax);
      canvas.drawLine(
        Offset(_left, y),
        Offset(_left + chartWidth, y),
        gridPaint,
      );
      _paintText(
        canvas,
        size,
        '\$${Formatters.compact(value)}',
        style,
        Offset(_left - 6, y),
        alignRight: true,
        centerY: true,
      );
    }

    if (stats.isEmpty) {
      return;
    }

    final int count = stats.length;
    final List<Offset> points = <Offset>[
      for (int i = 0; i < count; i++)
        Offset(
          count == 1
              ? _left + chartWidth / 2
              : _left + chartWidth * i / (count - 1),
          _top + chartHeight * (1 - (stats[i].value / niceMax).clamp(0.0, 1.0)),
        ),
    ];

    final Path path = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = lineColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );
    final Paint dotPaint = Paint()..color = lineColor;
    for (final Offset point in points) {
      canvas.drawCircle(point, 4, dotPaint);
    }

    for (int i = 0; i < count && i < stats.length; i++) {
      _paintText(
        canvas,
        size,
        Formatters.monthShort(stats[i].month),
        style,
        Offset(points[i].dx, _top + chartHeight + 8),
        centerX: true,
      );
    }
  }

  void _paintText(
    Canvas canvas,
    Size size,
    String text,
    TextStyle style,
    Offset anchor, {
    bool alignRight = false,
    bool centerX = false,
    bool centerY = false,
  }) {
    final TextPainter painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout();
    double dx = anchor.dx;
    double dy = anchor.dy;
    if (alignRight) {
      dx -= painter.width;
    }
    if (centerX) {
      dx -= painter.width / 2;
      dx = dx.clamp(0, math.max(0, size.width - painter.width));
    }
    if (centerY) {
      dy -= painter.height / 2;
    }
    painter.paint(canvas, Offset(dx, dy));
  }

  double _niceCeil(double value) {
    if (value <= 0) {
      return 3;
    }
    final double exponent = (math.log(value) / math.ln10).floorToDouble();
    final double fraction = value / math.pow(10, exponent);
    const List<double> steps = <double>[1, 1.5, 2, 2.5, 3, 4, 5, 6, 8, 10];
    double nice = steps.last;
    for (final double step in steps) {
      if (fraction <= step + 1e-9) {
        nice = step;
        break;
      }
    }
    return nice * math.pow(10, exponent);
  }

  @override
  bool shouldRepaint(covariant _RevenueLinePainter oldDelegate) {
    if (oldDelegate.gridColor != gridColor ||
        oldDelegate.labelColor != labelColor ||
        oldDelegate.lineColor != lineColor ||
        oldDelegate.stats.length != stats.length) {
      return true;
    }
    for (int i = 0; i < stats.length; i++) {
      if (oldDelegate.stats[i].value != stats[i].value ||
          oldDelegate.stats[i].month != stats[i].month) {
        return true;
      }
    }
    return false;
  }
}

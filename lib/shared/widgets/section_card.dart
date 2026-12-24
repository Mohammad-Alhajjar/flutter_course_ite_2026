import 'package:flutter/material.dart';

/// Surface card with a hairline border and 12px radius, matching the design
/// system. Colors come from the app theme.
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.clipBehavior = Clip.antiAlias,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Clip clipBehavior;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: clipBehavior,
      child: Padding(padding: padding, child: child),
    );
  }
}

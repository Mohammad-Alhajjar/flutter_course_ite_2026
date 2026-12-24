import 'package:flutter/material.dart';

import '../../core/constants/constants_manager.dart';

/// Scrollable page body with responsive padding and a maximum content width.
class PageContainer extends StatelessWidget {
  const PageContainer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final double padding = width >= ConstantsManager.wideBreakpoint
            ? ConstantsManager.space3xl
            : width >= ConstantsManager.compactBreakpoint
            ? ConstantsManager.space2xl
            : ConstantsManager.spaceLg;

        return SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1680),
              child: child,
            ),
          ),
        );
      },
    );
  }
}

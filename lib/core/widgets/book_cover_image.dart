import 'package:flutter/material.dart';

import '../../app/theme/app_tokens.dart';

/// Displays a bundled book cover image with a consistent aspect ratio and fallback.
class BookCoverImage extends StatelessWidget {
  const BookCoverImage({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.opacity = 1.0,
    this.borderRadius = AppTokens.borderRadiusSm,
  });

  final String assetPath;
  final double? width;
  final double? height;
  final double opacity;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: borderRadius,
      child: Opacity(
        opacity: opacity,
        child: Image.asset(
          assetPath,
          width: width,
          height: height,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            width: width,
            height: height,
            color: colorScheme.surfaceContainer,
            alignment: Alignment.center,
            child: Icon(
              Icons.menu_book_rounded,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}

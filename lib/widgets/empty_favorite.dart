import 'package:flutter/material.dart';

import '../core/resources/app_colors.dart';

class EmptyFavorites extends StatelessWidget {
  const EmptyFavorites({super.key});

  /// Builds a message that shows when there are no favorites.
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.favorite_border_rounded,
            size: 56,
            color: AppColors.textSecondary,
          ),
          SizedBox(height: 12),
          Text(
            'No favorite products yet',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

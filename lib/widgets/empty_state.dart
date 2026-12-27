import 'package:flutter/material.dart';

import '../core/resources/app_colors.dart';

class EmptyHomePage extends StatelessWidget {
  const EmptyHomePage({super.key, required this.icon, required this.message});

  final IconData icon;
  final String message;

  /// Builds a centered icon and message for empty lists.
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: const BoxDecoration(
              color: AppColors.primarySoft,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 40, color: AppColors.primary),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

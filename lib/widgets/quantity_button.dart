import 'package:flutter/material.dart';

import '../core/resources/app_colors.dart';

class QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const QuantityButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  /// Builds a small button to decrease or increase the quantity.
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        foregroundColor: AppColors.primary,
        minimumSize: const Size(30, 30),
        padding: EdgeInsets.zero,
        iconSize: 18,
      ),
    );
  }
}

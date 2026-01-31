import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class IngredientChip extends StatelessWidget {
  final String ingredient;

  const IngredientChip({super.key, required this.ingredient});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.softGrey,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle_outline, size: 16, color: AppTheme.successGreen),
          const SizedBox(width: 6),
          Text(
            ingredient,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.darkText,
            ),
          ),
        ],
      ),
    );
  }
}
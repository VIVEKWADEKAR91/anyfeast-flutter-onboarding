import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class DishCard extends StatelessWidget {
  final String name;
  final String category;
  final int calories;
  final int prepTime;
  final VoidCallback? onTap;

  const DishCard({
    super.key,
    required this.name,
    required this.category,
    required this.calories,
    required this.prepTime,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.cardBackground,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppTheme.darkText.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: AppTheme.backgroundGradient,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Icon(Icons.restaurant, size: 50, color: AppTheme.cardBackground),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              name,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.darkText,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              category,
              style: const TextStyle(fontSize: 13, color: AppTheme.mutedText),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.local_fire_department, size: 16, color: AppTheme.primaryRed),
                const SizedBox(width: 4),
                Text(
                  '$calories cal',
                  style: const TextStyle(fontSize: 12, color: AppTheme.mutedText),
                ),
                const SizedBox(width: 12),
                const Icon(Icons.schedule, size: 16, color: AppTheme.mutedText),
                const SizedBox(width: 4),
                Text(
                  '$prepTime min',
                  style: const TextStyle(fontSize: 12, color: AppTheme.mutedText),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
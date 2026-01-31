// lib/widgets/onboarding_page.dart

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class OnboardingPageData {
  final IconData icon;
  final String title;
  final String subtitle;
  final Gradient gradient;

  const OnboardingPageData({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.gradient,
  });
}

/// Individual onboarding page with vertical breathing room
class OnboardingPage extends StatelessWidget {
  final OnboardingPageData data;

  const OnboardingPage({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        gradient: data.gradient,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon with glass effect
            Container(
              height: 220,
              width: 220,
              decoration: BoxDecoration(
                color: AppTheme.pureWhite.withOpacity(0.25),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 40,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              child: Icon(
                data.icon,
                size: 110,
                color: AppTheme.pureWhite,
              ),
            ),

            const SizedBox(height: 80),

            // Title with generous spacing
            Text(
              data.title,
              style: theme.textTheme.displayMedium?.copyWith(
                color: AppTheme.pureWhite,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 24),

            // Subtitle
            Text(
              data.subtitle,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: AppTheme.pureWhite.withOpacity(0.95),
                fontSize: 17,
                height: 1.6,
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }
}
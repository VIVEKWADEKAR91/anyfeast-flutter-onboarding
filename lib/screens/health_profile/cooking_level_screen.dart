// FILE: lib/screens/health_profile/cooking_level_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/info_card.dart';
import 'summary_screen.dart';

class CookingLevelScreen extends StatefulWidget {
  const CookingLevelScreen({super.key});

  @override
  State<CookingLevelScreen> createState() => _CookingLevelScreenState();
}

class _CookingLevelScreenState extends State<CookingLevelScreen> {
  String? _selectedLevel;

  final List<CookingOption> _options = const [
    CookingOption(
      value: 'beginner',
      icon: Icons.ramen_dining,
      title: 'Me Makes Noodles',
      description: 'Simple 1-pot meals, salads, basics',
      subtitle: 'You can cook: Quick recipes, 15-20 min prep',
    ),
    CookingOption(
      value: 'intermediate',
      icon: Icons.soup_kitchen,
      title: 'Me Cooks Edible Elements',
      description: 'Multi-step recipes, baking, grilling',
      subtitle: 'You can cook: Most recipes, 30-45 min prep',
    ),
    CookingOption(
      value: 'advanced',
      icon: Icons.restaurant,
      title: 'Me = Gordon Ramsay',
      description: 'Complex techniques, timing, plating',
      subtitle: 'You can cook: Anything, expert techniques',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cardBackground,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.darkText),
          onPressed: () => Navigator.of(context).pop(),
        ),
        backgroundColor: AppTheme.cardBackground,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'What\'s your cooking level?',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.darkText,
                      ),
                    ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2, end: 0),
                    const SizedBox(height: 8),
                    const Text(
                      'We\'ll suggest recipes that match your skills',
                      style: TextStyle(fontSize: 14, color: AppTheme.mutedText),
                    ).animate().fadeIn(duration: 400.ms, delay: 100.ms).slideX(begin: -0.2, end: 0),
                    const SizedBox(height: 16),
                    const InfoCard(
                      icon: Icons.lightbulb_outline,
                      text: 'AI will match recipes to your comfort level and time',
                      backgroundColor: AppTheme.primaryLight,
                    ).animate().fadeIn(duration: 400.ms, delay: 200.ms).slideY(begin: 0.2, end: 0),
                    const SizedBox(height: 20),
                    ...List.generate(_options.length, (index) {
                      final option = _options[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: CookingLevelCard(
                          icon: option.icon,
                          title: option.title,
                          description: option.description,
                          subtitle: option.subtitle,
                          isSelected: _selectedLevel == option.value,
                          onTap: () {
                            setState(() {
                              _selectedLevel = option.value;
                            });
                          },
                        ).animate().fadeIn(duration: 400.ms, delay: (300 + index * 50).ms).slideX(begin: -0.2, end: 0),
                      );
                    }),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: PrimaryButton(
                text: 'Continue',
                onPressed: _selectedLevel != null
                    ? () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const SummaryScreen()),
                  );
                }
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CookingOption {
  final String value;
  final IconData icon;
  final String title;
  final String description;
  final String subtitle;

  const CookingOption({
    required this.value,
    required this.icon,
    required this.title,
    required this.description,
    required this.subtitle,
  });
}

class CookingLevelCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const CookingLevelCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryRed.withOpacity(0.05) : AppTheme.cardBackground,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? AppTheme.primaryRed : AppTheme.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primaryRed.withOpacity(0.2) : AppTheme.softGrey,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 28,
                color: isSelected ? AppTheme.primaryRed : AppTheme.mutedText,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? AppTheme.primaryRed : AppTheme.darkText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 13, color: AppTheme.mutedText),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                      color: AppTheme.primaryRed,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: AppTheme.primaryRed, size: 24),
          ],
        ),
      ),
    );
  }
}
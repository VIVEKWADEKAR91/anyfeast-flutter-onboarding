// FILE: lib/screens/health_profile/activity_level_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/option_card.dart';
import '../../widgets/info_card.dart';
import 'diet_plan_screen.dart';

class ActivityLevelScreen extends StatefulWidget {
  const ActivityLevelScreen({super.key});

  @override
  State<ActivityLevelScreen> createState() => _ActivityLevelScreenState();
}

class _ActivityLevelScreenState extends State<ActivityLevelScreen> {
  String? _selectedLevel;

  final List<ActivityOption> _options = const [
    ActivityOption(
      value: 'sedentary',
      icon: Icons.weekend,
      title: 'Sedentary',
      description: 'Little to no exercise, desk job',
    ),
    ActivityOption(
      value: 'light',
      icon: Icons.directions_walk,
      title: 'Lightly Active',
      description: 'Light exercise 1-3 days/week',
    ),
    ActivityOption(
      value: 'moderate',
      icon: Icons.directions_run,
      title: 'Moderately Active',
      description: 'Moderate exercise 3-5 days/week',
    ),
    ActivityOption(
      value: 'active',
      icon: Icons.fitness_center,
      title: 'Very Active',
      description: 'Hard exercise 6-7 days/week',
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
                      'How active are you?',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.darkText,
                      ),
                    ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2, end: 0),
                    const SizedBox(height: 8),
                    const Text(
                      'This helps us calculate your calorie needs',
                      style: TextStyle(fontSize: 14, color: AppTheme.mutedText),
                    ).animate().fadeIn(duration: 400.ms, delay: 100.ms).slideX(begin: -0.2, end: 0),
                    const SizedBox(height: 16),
                    const InfoCard(
                      icon: Icons.auto_awesome,
                      text: 'We\'ll calculate your calorie needs based on this',
                      backgroundColor: AppTheme.primaryLight,
                    ).animate().fadeIn(duration: 400.ms, delay: 200.ms).slideY(begin: 0.2, end: 0),
                    const SizedBox(height: 20),
                    ...List.generate(_options.length, (index) {
                      final option = _options[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: OptionCard(
                          icon: option.icon,
                          title: option.title,
                          description: option.description,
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
                    MaterialPageRoute(builder: (_) => const DietPlanScreen()),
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

class ActivityOption {
  final String value;
  final IconData icon;
  final String title;
  final String description;

  const ActivityOption({
    required this.value,
    required this.icon,
    required this.title,
    required this.description,
  });
}
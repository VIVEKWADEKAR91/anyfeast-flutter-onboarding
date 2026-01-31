// FILE: lib/screens/health_profile/preferences_budget_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/info_card.dart';
import 'cooking_level_screen.dart';

class PreferencesBudgetScreen extends StatefulWidget {
  const PreferencesBudgetScreen({super.key});

  @override
  State<PreferencesBudgetScreen> createState() => _PreferencesBudgetScreenState();
}

class _PreferencesBudgetScreenState extends State<PreferencesBudgetScreen> {
  double _weeklyBudget = 100;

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
                      'Weekly Budget',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.darkText,
                      ),
                    ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2, end: 0),
                    const SizedBox(height: 8),
                    const Text(
                      'Set your food budget for the week',
                      style: TextStyle(fontSize: 14, color: AppTheme.mutedText),
                    ).animate().fadeIn(duration: 400.ms, delay: 100.ms).slideX(begin: -0.2, end: 0),
                    const SizedBox(height: 16),
                    const InfoCard(
                      icon: Icons.auto_fix_high,
                      text: 'AI will optimize meals to fit this budget',
                      backgroundColor: Color(0xFFECFDF5),
                    ).animate().fadeIn(duration: 400.ms, delay: 200.ms).slideY(begin: 0.2, end: 0),
                    const SizedBox(height: 32),
                    Container(
                      height: 120,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppTheme.primaryRed.withOpacity(0.1),
                            AppTheme.primaryRed.withOpacity(0.05),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Weekly Budget',
                            style: TextStyle(fontSize: 12, color: AppTheme.mutedText),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '\$${_weeklyBudget.toInt()}',
                            style: const TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryRed,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'per week',
                            style: TextStyle(fontSize: 12, color: AppTheme.mutedText),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(duration: 400.ms, delay: 300.ms).scale(begin: const Offset(0.9, 0.9)),
                    const SizedBox(height: 24),
                    SliderTheme(
                      data: SliderThemeData(
                        trackHeight: 6,
                        activeTrackColor: AppTheme.primaryRed,
                        inactiveTrackColor: AppTheme.border,
                        thumbColor: AppTheme.primaryRed,
                        overlayColor: AppTheme.primaryRed.withOpacity(0.2),
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
                        overlayShape: const RoundSliderOverlayShape(overlayRadius: 24),
                      ),
                      child: Slider(
                        value: _weeklyBudget,
                        min: 20,
                        max: 300,
                        divisions: 28,
                        onChanged: (value) {
                          setState(() {
                            _weeklyBudget = value;
                          });
                        },
                      ),
                    ).animate().fadeIn(duration: 400.ms, delay: 400.ms).slideY(begin: 0.2, end: 0),
                    const SizedBox(height: 8),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('\$20', style: TextStyle(fontSize: 12, color: AppTheme.mutedText)),
                        Text('\$300', style: TextStyle(fontSize: 12, color: AppTheme.mutedText)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.softGrey,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppTheme.border, width: 1),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: const BoxDecoration(
                              color: AppTheme.primaryLight,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.receipt_long,
                              size: 20,
                              color: AppTheme.primaryRed,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Estimated ${(_weeklyBudget / 25).toInt()}-${(_weeklyBudget / 15).toInt()} meals per week at this budget',
                              style: const TextStyle(fontSize: 13, color: AppTheme.mutedText),
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(duration: 400.ms, delay: 500.ms).slideY(begin: 0.2, end: 0),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: PrimaryButton(
                text: 'Continue',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const CookingLevelScreen()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
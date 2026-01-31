// FILE: lib/screens/health_profile/summary_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/metric_card.dart';
import '../home_screen.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppTheme.cardBackground,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        height: 140,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: AppTheme.backgroundGradient,
                          ),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.auto_awesome,
                                size: 48,
                                color: AppTheme.cardBackground,
                              ).animate().fadeIn(duration: 600.ms).scale(begin: const Offset(0.5, 0.5)),
                              const SizedBox(height: 12),
                              const Text(
                                'Your Plan is Ready!',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.cardBackground,
                                ),
                              ).animate().fadeIn(duration: 600.ms, delay: 200.ms).slideY(begin: 0.3, end: 0),
                              const SizedBox(height: 4),
                              Text(
                                'AI-optimized just for you',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppTheme.cardBackground.withOpacity(0.9),
                                ),
                              ).animate().fadeIn(duration: 600.ms, delay: 300.ms).slideY(begin: 0.3, end: 0),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    AppTheme.successGreen.withOpacity(0.1),
                                    AppTheme.successGreen.withOpacity(0.05),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: AppTheme.successGreen.withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 32,
                                        height: 32,
                                        decoration: BoxDecoration(
                                          color: AppTheme.successGreen.withOpacity(0.2),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.psychology,
                                          size: 18,
                                          color: AppTheme.successGreen,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      const Text(
                                        'How we built your plan',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: AppTheme.darkText,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  _buildInsightRow('Calculated calorie needs from your activity level'),
                                  const SizedBox(height: 8),
                                  _buildInsightRow('Balanced nutrition for your health goals'),
                                  const SizedBox(height: 8),
                                  _buildInsightRow('Filtered recipes by diet and allergies'),
                                  const SizedBox(height: 8),
                                  _buildInsightRow('Optimized for your budget and cooking level'),
                                ],
                              ),
                            ).animate().fadeIn(duration: 600.ms, delay: 400.ms).slideY(begin: 0.2, end: 0),
                            const SizedBox(height: 24),
                            const Text(
                              'Your Health Profile',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.darkText,
                              ),
                            ).animate().fadeIn(duration: 600.ms, delay: 500.ms).slideX(begin: -0.2, end: 0),
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: AppTheme.cardBackground,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppTheme.darkText.withOpacity(0.05),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: MetricCard(
                                          label: 'BMI',
                                          value: '22.4',
                                          unit: '',
                                          icon: Icons.person_outline,
                                          backgroundColor: AppTheme.primaryRed.withOpacity(0.1),
                                          iconColor: AppTheme.primaryRed,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: MetricCard(
                                          label: 'BMR',
                                          value: '1,650',
                                          unit: 'cal',
                                          icon: Icons.local_fire_department,
                                          backgroundColor: AppTheme.accentOrange.withOpacity(0.1),
                                          iconColor: AppTheme.accentOrange,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: MetricCard(
                                          label: 'TDEE',
                                          value: '2,310',
                                          unit: 'cal',
                                          icon: Icons.directions_run,
                                          backgroundColor: AppTheme.warningAmber.withOpacity(0.1),
                                          iconColor: AppTheme.warningAmber,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: MetricCard(
                                          label: 'DAILY GOAL',
                                          value: '2,000',
                                          unit: 'cal',
                                          icon: Icons.track_changes,
                                          backgroundColor: AppTheme.successGreen.withOpacity(0.1),
                                          iconColor: AppTheme.successGreen,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ).animate().fadeIn(duration: 600.ms, delay: 600.ms).slideY(begin: 0.2, end: 0),
                            const SizedBox(height: 24),
                            _buildSummaryCard(
                              icon: Icons.restaurant_menu,
                              title: 'Your Weekly Plan',
                              items: [
                                '21 meals per week',
                                '30 minutes of cooking',
                                'Variety of cuisines',
                              ],
                            ).animate().fadeIn(duration: 600.ms, delay: 700.ms).slideY(begin: 0.2, end: 0),
                            const SizedBox(height: 16),
                            _buildSummaryCard(
                              icon: Icons.account_balance_wallet,
                              title: 'Budget Allocation',
                              items: [
                                '\$100 per week',
                                '\$5 per meal',
                                'Cost-optimized recipes',
                              ],
                            ).animate().fadeIn(duration: 600.ms, delay: 800.ms).slideY(begin: 0.2, end: 0),
                            const SizedBox(height: 16),
                            _buildSummaryCard(
                              icon: Icons.favorite,
                              title: 'Nutrition Goals',
                              items: [
                                '2,000 calories/day',
                                'Balanced macros',
                                'High protein focus',
                              ],
                            ).animate().fadeIn(duration: 600.ms, delay: 900.ms).slideY(begin: 0.2, end: 0),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: PrimaryButton(
                  text: 'Complete Setup & Get My Meals',
                  icon: Icons.check_circle,
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                          (route) => false,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
    );
  }
  Widget _buildInsightRow(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.check_circle, size: 16, color: AppTheme.successGreen),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.mutedText,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
  Widget _buildSummaryCard({
    required IconData icon,
    required String title,
    required List<String> items,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.softGrey,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border, width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: AppTheme.primaryLight,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 24, color: AppTheme.primaryRed),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.darkText,
                  ),
                ),
                const SizedBox(height: 8),
                ...items.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    '• $item',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.mutedText,
                    ),
                  ),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
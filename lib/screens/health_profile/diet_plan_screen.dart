  // FILE: lib/screens/health_profile/diet_plan_screen.dart
  import 'package:flutter/material.dart';
  import 'package:flutter_animate/flutter_animate.dart';
  import '../../theme/app_theme.dart';
  import '../../widgets/primary_button.dart';
  import '../../widgets/info_card.dart';
  import 'allergies_screen.dart';

  class DietPlanScreen extends StatefulWidget {
    const DietPlanScreen({super.key});

    @override
    State<DietPlanScreen> createState() => _DietPlanScreenState();
  }

  class _DietPlanScreenState extends State<DietPlanScreen> {
    String? _selectedDiet;

    final List<DietOption> _options = const [
      DietOption(
        value: 'vegetarian',
        icon: Icons.spa,
        title: 'Vegetarian',
        description: 'No meat, but includes dairy & eggs',
      ),
      DietOption(
        value: 'nonveg',
        icon: Icons.restaurant,
        title: 'Non-Vegetarian',
        description: 'Includes all food types',
      ),
      DietOption(
        value: 'vegan',
        icon: Icons.eco,
        title: 'Vegan',
        description: 'Plant-based only',
      ),
      DietOption(
        value: 'pescatarian',
        icon: Icons.set_meal,
        title: 'Pescatarian',
        description: 'Vegetarian + seafood',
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
                        'Choose your diet plan',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.darkText,
                        ),
                      ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2, end: 0),
                      const SizedBox(height: 8),
                      const Text(
                        'We\'ll personalize recipes based on your preference',
                        style: TextStyle(fontSize: 14, color: AppTheme.mutedText),
                      ).animate().fadeIn(duration: 400.ms, delay: 100.ms).slideX(begin: -0.2, end: 0),
                      const SizedBox(height: 16),
                      const InfoCard(
                        icon: Icons.filter_alt,
                        text: 'This helps us filter recipes and avoid unsuitable ingredients',
                        backgroundColor: AppTheme.primaryLight,
                      ).animate().fadeIn(duration: 400.ms, delay: 200.ms).slideY(begin: 0.2, end: 0),
                      const SizedBox(height: 20),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.9,
                        ),
                        itemCount: _options.length,
                        itemBuilder: (context, index) {
                          final option = _options[index];
                          return DietCard(
                            icon: option.icon,
                            title: option.title,
                            description: option.description,
                            isSelected: _selectedDiet == option.value,
                            onTap: () {
                              setState(() {
                                _selectedDiet = option.value;
                              });
                            },
                          ).animate().fadeIn(duration: 400.ms, delay: (300 + index * 50).ms).scale(begin: const Offset(0.8, 0.8));
                        },
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: PrimaryButton(
                  text: 'Continue',
                  onPressed: _selectedDiet != null
                      ? () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const AllergiesScreen()),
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

  class DietOption {
    final String value;
    final IconData icon;
    final String title;
    final String description;

    const DietOption({
      required this.value,
      required this.icon,
      required this.title,
      required this.description,
    });
  }

  class DietCard extends StatelessWidget {
    final IconData icon;
    final String title;
    final String description;
    final bool isSelected;
    final VoidCallback onTap;

    const DietCard({
      super.key,
      required this.icon,
      required this.title,
      required this.description,
      required this.isSelected,
      required this.onTap,
    });

    @override
    Widget build(BuildContext context) {
      return GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.primaryRed.withOpacity(0.1) : AppTheme.cardBackground,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isSelected ? AppTheme.primaryRed : AppTheme.border,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primaryRed.withOpacity(0.2) : AppTheme.softGrey,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 24,
                  color: isSelected ? AppTheme.primaryRed : AppTheme.mutedText,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? AppTheme.primaryRed : AppTheme.darkText,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(fontSize: 11, color: AppTheme.mutedText),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (isSelected) ...[
                const SizedBox(height: 8),
                const Icon(Icons.check_circle, color: AppTheme.primaryRed, size: 20),
              ],
            ],
          ),
        ),
      );
    }
  }
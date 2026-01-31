// FILE: lib/screens/settings_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.all(20.0),
                child: Text(
                  'Settings',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.darkText,
                  ),
                ),
              ),
              _buildSettingSection(
                'Account',
                [
                  _buildSettingItem(Icons.person, 'Profile', () {}),
                  _buildSettingItem(Icons.notifications, 'Notifications', () {}),
                  _buildSettingItem(Icons.lock, 'Privacy', () {}),
                ],
              ),
              _buildSettingSection(
                'Preferences',
                [
                  _buildSettingItem(Icons.restaurant_menu, 'Dietary Preferences', () {}),
                  _buildSettingItem(Icons.shopping_bag, 'Shopping List', () {}),
                  _buildSettingItem(Icons.language, 'Language', () {}),
                ],
              ),
              _buildSettingSection(
                'Support',
                [
                  _buildSettingItem(Icons.help, 'Help Center', () {}),
                  _buildSettingItem(Icons.feedback, 'Send Feedback', () {}),
                  _buildSettingItem(Icons.info, 'About', () {}),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.mutedText,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: AppTheme.cardBackground,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(children: items),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildSettingItem(IconData icon, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.primaryRed),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppTheme.darkText,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: AppTheme.mutedText),
          ],
        ),
      ),
    );
  }
}
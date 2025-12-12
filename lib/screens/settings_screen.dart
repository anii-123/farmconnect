import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_dimensions.dart';
import '../utils/translation_extension.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
import 'help_support_screen.dart';
import 'about_app_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<LanguageProvider, ThemeProvider>(
      builder: (context, languageProvider, themeProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(context.tr('settings')),
          ),
          body: ListView(
            padding: AppDimensions.paddingMd,
            children: [
              _buildSectionHeader(context, context.tr('general')),
              _buildLanguageTile(context, languageProvider),
              _buildSwitchTile(
                context, 
                context.tr('notifications'), 
                true,
                (_) {}, // Mock
              ),
              _buildSwitchTile(
                context, 
                context.tr('dark_mode'), 
                themeProvider.isDarkMode,
                (val) => themeProvider.toggleTheme(val),
              ),
              
              const SizedBox(height: AppDimensions.lg),
              
              _buildSectionHeader(context, context.tr('help_support')),

              _buildActionTile(
                context, 
                Icons.help_outline, 
                context.tr('help_support'),
                () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HelpSupportScreen()),
                ),
              ),
              _buildActionTile(
                context, 
                Icons.info_outline, 
                context.tr('about_app'),
                () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutAppScreen()),
                ),
              ),
              
              const SizedBox(height: AppDimensions.lg),
              
              Center(
                child: Text(
                  '${context.tr('app_version')} 1.0.0',
                  style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.sm),
      child: Text(
        title.toUpperCase(),
        style: AppTextStyles.caption.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildLanguageTile(BuildContext context, LanguageProvider provider) {
    return Card(
      elevation: 0,
      color: Theme.of(context).cardColor,
      margin: const EdgeInsets.only(bottom: AppDimensions.sm),
      shape: RoundedRectangleBorder(
        borderRadius: AppDimensions.borderRadiusSm,
        side: BorderSide(color: AppColors.divider.withOpacity(0.5)),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.language, color: Theme.of(context).colorScheme.primary, size: 20),
        ),
        title: Text(context.tr('change_language'), style: Theme.of(context).textTheme.bodyMedium),
        trailing: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: provider.currentLanguage.code,
            icon: const Icon(Icons.arrow_forward_ios, size: 14),
            onChanged: (String? newValue) {
              if (newValue != null) {
                provider.changeLanguage(AppLanguage.fromCode(newValue));
              }
            },
            items: const [
              DropdownMenuItem(value: 'en', child: Text('English')),
              DropdownMenuItem(value: 'hi', child: Text('हिंदी')),
              DropdownMenuItem(value: 'mr', child: Text('मराठी')),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchTile(
      BuildContext context, 
      String title, 
      bool value,
      Function(bool) onChanged,
  ) {
    return Card(
      elevation: 0,
      color: Theme.of(context).cardColor,
      margin: const EdgeInsets.only(bottom: AppDimensions.sm),
      shape: RoundedRectangleBorder(
        borderRadius: AppDimensions.borderRadiusSm,
        side: BorderSide(color: AppColors.divider.withOpacity(0.5)),
      ),
      child: SwitchListTile(
        title: Text(title, style: Theme.of(context).textTheme.bodyMedium),
        value: value,
        activeColor: Theme.of(context).colorScheme.primary,
        onChanged: onChanged,
        secondary: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            title.contains('Dark') ? Icons.dark_mode : Icons.notifications, 
            color: Theme.of(context).colorScheme.primary, 
            size: 20,
          ),
        ),
      ),
    );
  }

  Widget _buildActionTile(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return Card(
      elevation: 0,
      color: Theme.of(context).cardColor,
      margin: const EdgeInsets.only(bottom: AppDimensions.sm),
      shape: RoundedRectangleBorder(
        borderRadius: AppDimensions.borderRadiusSm,
        side: BorderSide(color: AppColors.divider.withOpacity(0.5)),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: Theme.of(context).colorScheme.primary, size: 20),
        ),
        title: Text(title, style: Theme.of(context).textTheme.bodyMedium),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textTertiary),
        onTap: onTap,
      ),
    );
  }
}

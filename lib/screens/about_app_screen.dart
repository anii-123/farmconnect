import 'package:flutter/material.dart';
import '../utils/app_dimensions.dart';
import '../utils/app_colors.dart';
import '../utils/translation_extension.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('about_app')),
      ),
      body: Center(
        child: Padding(
          padding: AppDimensions.paddingLg,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.agriculture,
                  size: 80,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: AppDimensions.lg),
              Text(
                'FarmConnect',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: AppDimensions.sm),
              Text(
                'Version 1.0.0',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).textTheme.bodySmall?.color,
                ),
              ),
              const SizedBox(height: AppDimensions.xl),
              Text(
                'Empowering farmers through digital connectivity. FarmConnect helps in managing farmer registrations, tracking crop data, and providing timely updates.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const Spacer(),
              _buildLink(context, 'Terms of Service'),
              const SizedBox(height: AppDimensions.sm),
              _buildLink(context, 'Privacy Policy'),
              const SizedBox(height: AppDimensions.lg),
              Text(
                '© 2025 FarmConnect. All rights reserved.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: AppDimensions.xl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLink(BuildContext context, String text) {
    return InkWell(
      onTap: () {
        // Mock link
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Opening $text...')),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.primary,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
  }
}

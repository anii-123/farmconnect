import 'package:flutter/material.dart';
import '../utils/app_dimensions.dart';
import '../utils/translation_extension.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('help_support')),
      ),
      body: ListView(
        padding: AppDimensions.paddingMd,
        children: [
          Text(
            'Frequently Asked Questions',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppDimensions.md),
          _buildFaqItem(
            context,
            'How do I register a new farmer?',
            'Go to the Dashboard and click on the "Register Farmer" button. Fill in the required details properly.',
          ),
          _buildFaqItem(
            context,
            'Can I edit farmer details?',
            'Yes, navigate to the Farmers List, search for the farmer, tap on their card, and verify details.',
          ),
          _buildFaqItem(
            context,
            'How does offline mode work?',
            'The app automatically saves data locally when offline and syncs when connection is restored.',
          ),
          const SizedBox(height: AppDimensions.xl),
          Text(
            'Contact Us',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppDimensions.md),
          Card(
            child: ListTile(
              leading: Icon(Icons.email, color: Theme.of(context).colorScheme.primary),
              title: Text('support@farmconnect.gov.in', style: Theme.of(context).textTheme.bodyMedium),
              subtitle: Text('Email Support', style: Theme.of(context).textTheme.bodySmall),
              onTap: () {
                // Mock email launch
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening email client...')),
                );
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.phone, color: Theme.of(context).colorScheme.primary),
              title: Text('1800-123-4567', style: Theme.of(context).textTheme.bodyMedium),
              subtitle: Text('Toll Free Helpline', style: Theme.of(context).textTheme.bodySmall),
              onTap: () {
                // Mock phone call
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Calling helpline...')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaqItem(BuildContext context, String question, String answer) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppDimensions.sm),
      child: ExpansionTile(
        title: Text(
          question, 
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              answer,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

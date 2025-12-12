import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'auth/login_screen.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_dimensions.dart';
import '../utils/translation_extension.dart';
import '../providers/language_provider.dart';
import '../widgets/language_switcher.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<LanguageProvider, AuthProvider>(
      builder: (context, languageProvider, auth, child) {
        final user = auth.currentUser;
        if (user == null) {
            // Fallback UI or redirect
            return const Scaffold(body: Center(child: Text('User not logged in')));
        }
        return Scaffold(
          appBar: AppBar(
            title: Text(context.tr('profile')),
            actions: const [LanguageSwitcher()],
          ),
          body: SingleChildScrollView(
            padding: AppDimensions.paddingMd,
            child: Column(
              children: [
                const SizedBox(height: AppDimensions.lg),
                _buildProfileHeader(context),
                const SizedBox(height: AppDimensions.xl),
                _buildInfoSection(context),
                const SizedBox(height: AppDimensions.xl),
                _buildLogoutButton(context),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    final user = Provider.of<AuthProvider>(context).currentUser;
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 3),
              ),
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                child: Icon(Icons.person, size: 50, color: Theme.of(context).colorScheme.primary),
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                color: AppColors.accent,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: const Icon(Icons.edit, size: 16, color: Colors.white),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.md),
        Text(
          user?.name ?? 'Guest',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppDimensions.xs),
        Text(
          user?.designation ?? context.tr('designation'),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
             color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoSection(BuildContext context) {
    final user = Provider.of<AuthProvider>(context).currentUser;
    return Container(
      padding: AppDimensions.paddingMd,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: AppDimensions.borderRadiusMd,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr('officer_details'),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppDimensions.lg),
          _buildInfoRow(context, Icons.badge, context.tr('employee_id'), user?.employeeId ?? 'N/A'),
          const Divider(height: AppDimensions.xl),
          _buildInfoRow(context, Icons.email, 'Email', user?.email ?? 'N/A'),
          const Divider(height: AppDimensions.xl),
          _buildInfoRow(context, Icons.phone, context.tr('mobile_number'), user?.phone ?? 'N/A'),
          const Divider(height: AppDimensions.xl),
          _buildInfoRow(context, Icons.location_city, context.tr('villages_covered'), '5'), // Static for now
        ],
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: AppColors.textTertiary, size: 20),
        const SizedBox(width: AppDimensions.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () {
          Provider.of<AuthProvider>(context, listen: false).logout();
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const LoginScreen()),
            (route) => false,
          );
        },
        icon: const Icon(Icons.logout, color: AppColors.error),
        label: Text(
          context.tr('logout'),
          style: const TextStyle(color: AppColors.error),
        ),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.error),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../models/farmer_model.dart';
import '../providers/language_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_dimensions.dart';
import '../utils/validators.dart';
import '../utils/translation_extension.dart';
import '../widgets/language_switcher.dart';
import '../services/location_service.dart';
import 'registration_screen.dart';
import 'main_screen.dart';

/// Success screen shown after farmer registration
class SuccessScreen extends StatelessWidget {
  final FarmerModel farmer;

  const SuccessScreen({super.key, required this.farmer});

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            actions: const [LanguageSwitcher()],
          ),
          body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE8F5E9), Colors.white],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: AppDimensions.paddingLg,
            child: Column(
              children: [
                const SizedBox(height: AppDimensions.xxl),
                
                // Success Animation
                _buildSuccessAnimation(),
                
                const SizedBox(height: AppDimensions.xl),
                
                // Success Message
                Text(
                  context.tr('registration_successful'),
                  style: AppTextStyles.h1.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ).animate()
                  .fadeIn(delay: 400.ms, duration: 600.ms)
                  .slideY(begin: 0.3, end: 0),
                
                const SizedBox(height: AppDimensions.sm),
                
                Text(
                  context.tr('farmer_saved'),
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ).animate()
                  .fadeIn(delay: 600.ms, duration: 600.ms),
                
                const SizedBox(height: AppDimensions.xl),
                
                // Summary Card
                _buildSummaryCard(context),
                
                const SizedBox(height: AppDimensions.xl),
                
                // Action Buttons
                _buildActionButtons(context),
                
                const SizedBox(height: AppDimensions.lg),
              ],
            ),
          ),
        ), // SafeArea
      ), // Container
    ); // Scaffold
      },
    ); // Consumer
  }

  Widget _buildSuccessAnimation() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.success,
        boxShadow: [
          BoxShadow(
            color: AppColors.success.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: const Icon(
        Icons.check,
        size: 60,
        color: Colors.white,
      ),
    ).animate()
      .scale(
        duration: 800.ms,
        curve: Curves.elasticOut,
      )
      .then()
      .shake(hz: 2, duration: 400.ms);
  }

  Widget _buildSummaryCard(BuildContext context) {
    return Container(
      padding: AppDimensions.paddingLg,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppDimensions.borderRadiusLg,
        border: const Border(
          top: BorderSide(color: AppColors.success, width: 4),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowMedium,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Avatar
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.primaryContainer,
            child: Text(
              farmer.farmerName[0].toUpperCase(),
              style: AppTextStyles.h2.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
          
          const SizedBox(height: AppDimensions.md),
          
          // Name
          Text(
            farmer.farmerName,
            style: AppTextStyles.h3,
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppDimensions.sm),
          
          // Registration ID
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.md,
              vertical: AppDimensions.sm,
            ),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: AppDimensions.borderRadiusLg,
            ),
            child: Text(
              'ID: ${farmer.id?.toString().padLeft(6, '0') ?? 'PENDING'}',
              style: AppTextStyles.caption.copyWith(
                fontFamily: 'monospace',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          
          const SizedBox(height: AppDimensions.lg),
          
          // Quick Info Grid
          Row(
            children: [
              Expanded(
                child: _buildInfoItem(
                  Icons.phone,
                  context.tr('mobile'),
                  '+91 ${Validators.formatMobileNumber(farmer.mobileNumber)}',
                ),
              ),
              Expanded(
                child: _buildInfoItem(
                  Icons.location_on,
                  context.tr('village'),
                  farmer.village,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.md),
          
          Row(
            children: [
              Expanded(
                child: _buildInfoItem(
                  Icons.grass,
                  context.tr('crop'),
                  farmer.cropName,
                ),
              ),
              Expanded(
                child: _buildInfoItem(
                  Icons.navigation,
                  context.tr('distance'),
                  LocationService.instance.formatDistance(farmer.distanceFromApmc),
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate()
      .fadeIn(delay: 800.ms, duration: 600.ms)
      .slideY(begin: 0.2, end: 0);
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(height: AppDimensions.xs),
        Text(
          label,
          style: AppTextStyles.caption.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: AppTextStyles.caption.copyWith(
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        // Primary Button
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => const MainScreen(initialIndex: 1),
                ),
                (route) => false,
              );
            },
            icon: const Icon(Icons.list_alt),
            label: Text(context.tr('view_all_farmers')),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
            ),
          ),
        ).animate()
          .fadeIn(delay: 1000.ms, duration: 400.ms)
          .slideX(begin: -0.2, end: 0),
        
        const SizedBox(height: AppDimensions.md),
        
        // Secondary Button
        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => const RegistrationScreen(),
                ),
                (route) => route.isFirst,
              );
            },
            icon: const Icon(Icons.add),
            label: Text(context.tr('register_another')),
          ),
        ).animate()
          .fadeIn(delay: 1100.ms, duration: 400.ms)
          .slideX(begin: -0.2, end: 0),
        
        const SizedBox(height: AppDimensions.sm),
        
        // Tertiary Button
        TextButton(
          onPressed: () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(
                builder: (context) => const MainScreen(initialIndex: 0),
              ),
              (route) => false,
            );
          },
          child: Text(context.tr('back_to_home')),
        ).animate()
          .fadeIn(delay: 1200.ms, duration: 400.ms),
      ],
    );
  }
}

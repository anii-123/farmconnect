import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/farmer_model.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_dimensions.dart';
import '../utils/validators.dart';
import '../services/location_service.dart';
import '../utils/constants.dart';

/// Detailed view of a single farmer
class FarmerDetailScreen extends StatelessWidget {
  final FarmerModel farmer;

  const FarmerDetailScreen({super.key, required this.farmer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildContactCard(),
                _buildLocationCard(),
                _buildFarmingCard(),
                _buildDistanceCard(),
                _buildRegistrationCard(),
                const SizedBox(height: AppDimensions.xl),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.getCropColor(farmer.cropName),
                AppColors.getCropColor(farmer.cropName).withOpacity(0.7),
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: AppDimensions.xl),
                CircleAvatar(
                  radius: 48,
                  backgroundColor: AppColors.textOnPrimary,
                  child: Text(
                    farmer.farmerName[0].toUpperCase(),
                    style: AppTextStyles.display.copyWith(
                      color: AppColors.getCropColor(farmer.cropName),
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.md),
                Text(
                  farmer.farmerName,
                  style: AppTextStyles.h1OnPrimary,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppDimensions.xs),
                Text(
                  '+91 ${Validators.formatMobileNumber(farmer.mobileNumber)}',
                  style: AppTextStyles.bodyOnPrimary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContactCard() {
    return _buildInfoCard(
      title: 'Contact Information',
      icon: Icons.phone,
      children: [
        _buildDetailRow('Mobile Number', '+91 ${Validators.formatMobileNumber(farmer.mobileNumber)}'),
        _buildDetailRow('PIN Code', farmer.pinCode),
      ],
    );
  }

  Widget _buildLocationCard() {
    return _buildInfoCard(
      title: 'Location Details',
      icon: Icons.location_on,
      children: [
        _buildDetailRow('Village', farmer.village),
        _buildDetailRow('Taluka/Block', farmer.taluka),
        _buildDetailRow('District', farmer.district),
        _buildDetailRow('State', farmer.state),
      ],
    );
  }

  Widget _buildFarmingCard() {
    final daysUntilHarvest = farmer.harvestingDate.difference(DateTime.now()).inDays;
    
    return _buildInfoCard(
      title: 'Farm Information',
      icon: Icons.agriculture,
      children: [
        _buildDetailRow('Crop', farmer.cropName),
        _buildDetailRow('Acreage', '${farmer.acreage.toStringAsFixed(2)} acres'),
        _buildDetailRow(
          'Harvesting Date',
          DateFormat('dd MMMM yyyy').format(farmer.harvestingDate),
        ),
        if (daysUntilHarvest > 0)
          Container(
            margin: const EdgeInsets.only(top: AppDimensions.sm),
            padding: AppDimensions.paddingSm,
            decoration: BoxDecoration(
              color: AppColors.successLight.withOpacity(0.2),
              borderRadius: AppDimensions.borderRadiusSm,
              border: Border.all(color: AppColors.success.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                const Icon(Icons.schedule, size: 20, color: AppColors.success),
                const SizedBox(width: AppDimensions.sm),
                Text(
                  '$daysUntilHarvest days until harvest',
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.success,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildDistanceCard() {
    return _buildInfoCard(
      title: 'Distance from APMC Market',
      icon: Icons.navigation,
      children: [
        Container(
          padding: AppDimensions.paddingMd,
          decoration: BoxDecoration(
            color: AppColors.accentContainer,
            borderRadius: AppDimensions.borderRadiusMd,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LocationService.instance.formatDistance(farmer.distanceFromApmc),
                style: AppTextStyles.statNumber.copyWith(
                  color: AppColors.accent,
                  fontSize: 36,
                ),
              ),
              const SizedBox(height: AppDimensions.xs),
              Text(
                'from ${AppConstants.apmcName}',
                style: AppTextStyles.caption,
              ),
              if (farmer.latitude != null && farmer.longitude != null)
                Padding(
                  padding: const EdgeInsets.only(top: AppDimensions.sm),
                  child: Text(
                    'Location: ${farmer.latitude!.toStringAsFixed(6)}, ${farmer.longitude!.toStringAsFixed(6)}',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRegistrationCard() {
    return _buildInfoCard(
      title: 'Registration Details',
      icon: Icons.info_outline,
      children: [
        _buildDetailRow(
          'Registered On',
          DateFormat('dd MMMM yyyy, hh:mm a').format(farmer.createdAt),
        ),
        if (farmer.updatedAt != farmer.createdAt)
          _buildDetailRow(
            'Last Updated',
            DateFormat('dd MMMM yyyy, hh:mm a').format(farmer.updatedAt),
          ),
      ],
    );
  }

  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.md,
        vertical: AppDimensions.sm,
      ),
      padding: AppDimensions.paddingMd,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppDimensions.borderRadiusMd,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primary),
              const SizedBox(width: AppDimensions.sm),
              Text(title, style: AppTextStyles.h3),
            ],
          ),
          const SizedBox(height: AppDimensions.md),
          ...children,
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: AppTextStyles.bodySecondary,
            ),
          ),
          const SizedBox(width: AppDimensions.md),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.bodyLargeBold,
            ),
          ),
        ],
      ),
    );
  }
}

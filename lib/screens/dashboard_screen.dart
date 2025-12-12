import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/farmer_provider.dart';
import '../providers/language_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_dimensions.dart';
import '../utils/translation_extension.dart';
import '../services/location_service.dart';
import '../widgets/language_switcher.dart';
import 'registration_screen.dart';
import 'farmers_list_screen.dart';

/// Main dashboard screen with statistics and quick actions
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Map<String, dynamic> _statistics = {
    'totalFarmers': 0,
    'todaysRegistrations': 0,
    'totalAcreage': 0.0,
  };

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final provider = Provider.of<FarmerProvider>(context, listen: false);
    await provider.loadFarmers();
    final stats = await provider.getStatistics();
    setState(() {
      _statistics = stats;
    });
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    // Listen to language changes to rebuild UI
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Theme.of(context).colorScheme.primary,
                  Theme.of(context).scaffoldBackgroundColor,
                ],
                stops: const [0.0, 0.3],
              ),
            ),
            child: SafeArea(
              child: RefreshIndicator(
                onRefresh: _loadData,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(),
                      const SizedBox(height: AppDimensions.lg),
                      _buildStatisticsCards(),
                      const SizedBox(height: AppDimensions.xl),
                      _buildQuickActions(),
                      const SizedBox(height: AppDimensions.xl),
                      _buildRecentFarmers(),
                      const SizedBox(height: AppDimensions.xl),
                    ],
                  ),
                ),
              ),
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _navigateToRegistration(),
            icon: const Icon(Icons.add),
            label: Text(context.tr('register_farmer')),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: AppDimensions.paddingHorizontalLg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppDimensions.lg),
          Row(
            children: [
              const Icon(
                Icons.agriculture,
                color: AppColors.textOnPrimary,
                size: AppDimensions.iconXl,
              ),
              const SizedBox(width: AppDimensions.md),
              Expanded(
                child: Text(
                  context.tr('app_name'),
                  style: AppTextStyles.h1OnPrimary,
                ),
              ),
              const LanguageSwitcher(),
            ],
          ),
          const SizedBox(height: AppDimensions.sm),
          Text(
            '${_getGreeting()}!',
            style: AppTextStyles.bodyLargeOnPrimary.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: AppDimensions.xs),
          Text(
            'Manage your farmer registrations',
            style: AppTextStyles.bodyOnPrimary.copyWith(
              color: AppColors.textOnPrimary.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsCards() {
    return Padding(
      padding: AppDimensions.paddingHorizontalMd,
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              title: context.tr('total_farmers'),
              value: _statistics['totalFarmers'].toString(),
              icon: Icons.people,
              gradient: AppColors.primaryGradient,
            ),
          ),
          const SizedBox(width: AppDimensions.md),
          Expanded(
            child: _buildStatCard(
              title: context.tr('todays_registrations'),
              value: _statistics['todaysRegistrations'].toString(),
              icon: Icons.today,
              gradient: AppColors.accentGradient,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Gradient gradient,
  }) {
    return Container(
      padding: AppDimensions.paddingMd,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: AppDimensions.borderRadiusMd,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowMedium,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: AppColors.textOnPrimary,
            size: AppDimensions.iconLg,
          ),
          const SizedBox(height: AppDimensions.sm),
          Text(
            value,
            style: AppTextStyles.statNumber.copyWith(
              color: AppColors.textOnPrimary,
              fontSize: 28,
            ),
          ),
          Text(
            title,
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textOnPrimary.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Padding(
      padding: AppDimensions.paddingHorizontalMd,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr('quick_actions'),
            style: AppTextStyles.h2,
          ),
          const SizedBox(height: AppDimensions.md),
          _buildActionButton(
            title: context.tr('register_farmer'),
            subtitle: context.tr('register_farmer_desc'),
            icon: Icons.person_add,
            color: AppColors.primary,
            onTap: () => _navigateToRegistration(),
          ),
          const SizedBox(height: AppDimensions.md),
          _buildActionButton(
            title: context.tr('view_farmers'),
            subtitle: context.tr('view_farmers_desc'),
            icon: Icons.list_alt,
            color: AppColors.secondary,
            onTap: () => _navigateToFarmersList(),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppDimensions.borderRadiusMd,
        child: Container(
          padding: AppDimensions.paddingMd,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppDimensions.borderRadiusMd,
            border: Border.all(color: color.withOpacity(0.3)),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowLight,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppDimensions.md),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: AppDimensions.borderRadiusSm,
                ),
                child: Icon(icon, color: color, size: AppDimensions.iconLg),
              ),
              const SizedBox(width: AppDimensions.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.bodyLargeBold),
                    const SizedBox(height: AppDimensions.xs),
                    Text(
                      subtitle,
                      style: AppTextStyles.bodySecondary,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: AppColors.textSecondary,
                size: AppDimensions.iconSm,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentFarmers() {
    return Consumer<FarmerProvider>(
      builder: (context, provider, child) {
        final recentFarmers = provider.getRecentFarmers(limit: 5);

        if (recentFarmers.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: AppDimensions.paddingHorizontalMd,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(context.tr('recent_farmers'), style: AppTextStyles.h2),
                  TextButton(
                    onPressed: () => _navigateToFarmersList(),
                    child: Text(context.tr('view_all')),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.sm),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: recentFarmers.length,
              itemBuilder: (context, index) {
                final farmer = recentFarmers[index];
                return _buildRecentFarmerCard(farmer);
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildRecentFarmerCard(farmer) {
    final timeAgo = _getTimeAgo(farmer.createdAt);
    
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.md,
        vertical: AppDimensions.xs,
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
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.getCropColor(farmer.cropName),
            child: Text(
              farmer.farmerName[0].toUpperCase(),
              style: AppTextStyles.h3.copyWith(color: AppColors.textOnPrimary),
            ),
          ),
          const SizedBox(width: AppDimensions.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(farmer.farmerName, style: AppTextStyles.bodyLargeBold),
                const SizedBox(height: AppDimensions.xs),
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      size: AppDimensions.iconXs,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: AppDimensions.xs),
                    Text(
                      farmer.village,
                      style: AppTextStyles.caption,
                    ),
                    const SizedBox(width: AppDimensions.sm),
                    Text('•', style: AppTextStyles.caption),
                    const SizedBox(width: AppDimensions.sm),
                    Text(
                      farmer.cropName,
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text(
            timeAgo,
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  void _navigateToRegistration() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RegistrationScreen()),
    );
  }

  void _navigateToFarmersList() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const FarmersListScreen()),
    );
  }
}

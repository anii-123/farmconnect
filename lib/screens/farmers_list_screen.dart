import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/farmer_provider.dart';
import '../providers/language_provider.dart';
import '../models/farmer_model.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_dimensions.dart';
import '../utils/validators.dart';
import '../utils/translation_extension.dart';
import '../widgets/language_switcher.dart';
import '../services/location_service.dart';
import 'farmer_detail_screen.dart';
import 'main_screen.dart';

/// Screen showing all registered farmers with search and filter
class FarmersListScreen extends StatefulWidget {
  const FarmersListScreen({super.key});

  @override
  State<FarmersListScreen> createState() => _FarmersListScreenState();
}

class _FarmersListScreenState extends State<FarmersListScreen> {
  final _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _loadFarmers();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadFarmers() async {
    final provider = Provider.of<FarmerProvider>(context, listen: false);
    await provider.loadFarmers();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.home),
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const MainScreen(initialIndex: 0)),
                  (route) => false,
                );
              },
            ),
            title: _isSearching
                ? TextField(
                    controller: _searchController,
                    autofocus: true,
                    style: AppTextStyles.bodyOnPrimary,
                    decoration: InputDecoration(
                      hintText: context.tr('search_farmers'),
                      hintStyle: AppTextStyles.bodyOnPrimary.copyWith(
                        color: AppColors.textOnPrimary.withOpacity(0.7),
                      ),
                      border: InputBorder.none,
                    ),
                    onChanged: (value) {
                      Provider.of<FarmerProvider>(context, listen: false)
                          .searchFarmers(value);
                    },
                  )
                : Text(context.tr('registered_farmers')),
            actions: [
              const LanguageSwitcher(),
              IconButton(
                icon: Icon(_isSearching ? Icons.close : Icons.search),
                onPressed: () {
                  setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchController.clear();
                  Provider.of<FarmerProvider>(context, listen: false)
                      .searchFarmers('');
                }
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterSheet(),
          ),
        ],
      ),
      body: Consumer<FarmerProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 64,
                    color: AppColors.error,
                  ),
                  const SizedBox(height: AppDimensions.md),
                  Text(
                    context.tr('error_loading_farmers'),
                    style: AppTextStyles.h3,
                  ),
                  const SizedBox(height: AppDimensions.sm),
                  Text(
                    provider.error!,
                    style: AppTextStyles.bodySecondary,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppDimensions.lg),
                  ElevatedButton(
                    onPressed: () => _loadFarmers(),
                    child: Text(context.tr('retry')),
                  ),
                ],
              ),
            );
          }

          if (provider.farmers.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.people_outline,
                    size: 100,
                    color: AppColors.textTertiary,
                  ),
                  const SizedBox(height: AppDimensions.lg),
                  Text(
                    context.tr('no_farmers'),
                    style: AppTextStyles.h2,
                  ),
                  const SizedBox(height: AppDimensions.sm),
                  Text(
                    context.tr('start_registering'),
                    style: AppTextStyles.bodySecondary,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _loadFarmers,
            child: Column(
              children: [
                _buildFilterChips(context, provider),
                if (provider.selectedCrop != null || provider.selectedVillage != null)
                  _buildActiveFilters(provider),
                Expanded(
                  child: ListView.builder(
                    padding: AppDimensions.paddingMd,
                    itemCount: provider.farmers.length,
                    itemBuilder: (context, index) {
                      final farmer = provider.farmers[index];
                      return _buildFarmerCard(farmer);
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
        );
      },
    );
  }

  Widget _buildActiveFilters(FarmerProvider provider) {
    return Container(
      padding: AppDimensions.paddingSm,
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Row(
        children: [
          const Icon(Icons.filter_alt, size: 20, color: AppColors.primary),
          const SizedBox(width: AppDimensions.sm),
          Expanded(
            child: Wrap(
              spacing: AppDimensions.sm,
              children: [
                if (provider.selectedCrop != null)
                  Chip(
                    label: Text(provider.selectedCrop!),
                    deleteIcon: const Icon(Icons.close, size: 16),
                    onDeleted: () => provider.filterByCrop(null),
                  ),
                if (provider.selectedVillage != null)
                  Chip(
                    label: Text(provider.selectedVillage!),
                    deleteIcon: const Icon(Icons.close, size: 16),
                    onDeleted: () => provider.filterByVillage(null),
                  ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => provider.clearFilters(),
            child: Text(context.tr('clear_all')),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips(BuildContext context, FarmerProvider provider) {
    final filters = [
      {'label': 'All', 'value': null},
      {'label': 'Nearby (<50km)', 'value': 'Nearby'},
      {'label': 'Moderate (50-100km)', 'value': 'Moderate'},
      {'label': 'Far (>100km)', 'value': 'Far'},
    ];

    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: 8),
      color: Theme.of(context).scaffoldBackgroundColor,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = provider.selectedDistance == filter['value'];
          return ChoiceChip(
            label: Text(filter['label'] as String),
            selected: isSelected,
            onSelected: (selected) {
              provider.filterByDistance(selected ? filter['value'] as String? : null);
            },
            selectedColor: Theme.of(context).colorScheme.primary,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : Theme.of(context).textTheme.bodyMedium?.color,
            ),
            backgroundColor: Theme.of(context).cardColor,
          );
        },
      ),
    );
  }

  Widget _buildFarmerCard(FarmerModel farmer) {
    // Determine distance badge color
    Color badgeColor;
    Color badgeBg;
    String badgeText;

    if (farmer.distanceFromApmc < 50) {
      badgeColor = Colors.green;
      badgeBg = Colors.green.withOpacity(0.1);
      badgeText = 'Nearby';
    } else if (farmer.distanceFromApmc <= 100) {
      badgeColor = Colors.orange;
      badgeBg = Colors.orange.withOpacity(0.1);
      badgeText = 'Moderate';
    } else {
      badgeColor = Colors.red;
      badgeBg = Colors.red.withOpacity(0.1);
      badgeText = 'Far';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: AppDimensions.md),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: InkWell(
        onTap: () => _navigateToDetails(farmer),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.getCropColor(farmer.cropName),
                    radius: 28,
                    child: Text(
                      farmer.farmerName.substring(0, 1).toUpperCase(),
                      style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          farmer.farmerName,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.phone, size: 14, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(Validators.formatMobileNumber(farmer.mobileNumber), style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              const Divider(height: 24),
              // Info Grid
              Row(
                children: [
                  Expanded(child: _buildInfoItem(Icons.place, farmer.village)),
                  Expanded(child: _buildInfoItem(Icons.grass, farmer.cropName)),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                   Expanded(child: _buildInfoItem(Icons.landscape, '${farmer.acreage} acres')),
                   Expanded(child: _buildInfoItem(Icons.calendar_today, DateFormat('dd MMM yyyy').format(farmer.harvestingDate))),
                ],
              ),
              const SizedBox(height: 16),
              // Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Distance Badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: badgeColor.withOpacity(0.5)),
                    ),
                    child: Text(
                      '${farmer.distanceFromApmc.toStringAsFixed(1)} km • $badgeText',
                      style: TextStyle(color: badgeColor, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.call, color: AppColors.primary),
                        onPressed: () {}, // Mock call
                        constraints: const BoxConstraints(),
                        padding: EdgeInsets.zero,
                      ),
                      const SizedBox(width: 16),
                      const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        const SizedBox(width: 6),
        Expanded(child: Text(text, style: Theme.of(context).textTheme.bodySmall, overflow: TextOverflow.ellipsis)),
      ],
    );
  }

  void _showFilterSheet() async {
    final provider = Provider.of<FarmerProvider>(context, listen: false);
    final crops = await provider.getUniqueCrops();
    final villages = await provider.getUniqueVillages();

    if (!mounted) return;

    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: AppDimensions.borderRadiusTopLg,
      ),
      builder: (context) {
        return Container(
          padding: AppDimensions.paddingLg,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(context.tr('filter_and_sort'), style: AppTextStyles.h2),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.lg),
              Text(context.tr('filter_by_crop'), style: AppTextStyles.bodyLargeBold),
              const SizedBox(height: AppDimensions.sm),
              Wrap(
                spacing: AppDimensions.sm,
                children: crops.map((crop) {
                  return FilterChip(
                    label: Text(crop),
                    selected: provider.selectedCrop == crop,
                    onSelected: (selected) {
                      provider.filterByCrop(selected ? crop : null);
                      Navigator.pop(context);
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: AppDimensions.lg),
              Text(context.tr('filter_by_village'), style: AppTextStyles.bodyLargeBold),
              const SizedBox(height: AppDimensions.sm),
              Wrap(
                spacing: AppDimensions.sm,
                children: villages.map((village) {
                  return FilterChip(
                    label: Text(village),
                    selected: provider.selectedVillage == village,
                    onSelected: (selected) {
                      provider.filterByVillage(selected ? village : null);
                      Navigator.pop(context);
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: AppDimensions.lg),
              Text(context.tr('sort_by'), style: AppTextStyles.bodyLargeBold),
              const SizedBox(height: AppDimensions.sm),
              Wrap(
                spacing: AppDimensions.sm,
                children: [
                  _buildSortChip('Name (A-Z)', 'name_asc', provider),
                  _buildSortChip('Distance (Near)', 'distance_asc', provider),
                  _buildSortChip('Newest First', 'date_newest', provider),
                  _buildSortChip('Acreage (High)', 'acreage_high', provider),
                ],
              ),
              const SizedBox(height: AppDimensions.lg),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSortChip(String label, String sortBy, FarmerProvider provider) {
    return ActionChip(
      label: Text(label),
      onPressed: () {
        provider.sortFarmers(sortBy);
        Navigator.pop(context);
      },
    );
  }

  void _confirmDelete(FarmerModel farmer) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.tr('delete')),
        content: Text(
          context.tr('delete_confirmation').replaceAll('this farmer', farmer.farmerName), // Imperfect but works for now, or use concatenation
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.tr('cancel')),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              final provider = Provider.of<FarmerProvider>(context, listen: false);
              final success = await provider.deleteFarmer(farmer.id!);
              
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      success
                          ? context.tr('delete_success')
                          : context.tr('delete_fail'),
                    ),
                    backgroundColor: success ? AppColors.success : AppColors.error,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _navigateToDetails(FarmerModel farmer) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FarmerDetailScreen(farmer: farmer),
      ),
    );
  }
}

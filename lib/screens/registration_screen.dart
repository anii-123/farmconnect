import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/farmer_model.dart';
import '../providers/farmer_provider.dart';
import '../providers/language_provider.dart';
import '../services/pincode_service.dart';
import '../services/location_service.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_dimensions.dart';
import '../utils/constants.dart';
import '../utils/validators.dart';
import '../utils/translation_extension.dart';
import '../widgets/language_switcher.dart';
import 'success_screen.dart';

/// Multi-step farmer registration form
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _pageController = PageController();
  
  // Controllers
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _pinCodeController = TextEditingController();
  final _stateController = TextEditingController();
  final _districtController = TextEditingController();
  final _talukaController = TextEditingController();
  final _villageController = TextEditingController();
  final _acreageController = TextEditingController();

  // State variables
  int _currentStep = 0;
  bool _isLoadingPinCode = false;
  bool _isLocationFieldsEnabled = false;
  List<String> _villages = [];
  String? _selectedCrop;
  DateTime? _harvestingDate;
  double? _distanceFromApmc;
  bool _isCalculatingDistance = false;

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _pinCodeController.dispose();
    _stateController.dispose();
    _districtController.dispose();
    _talukaController.dispose();
    _villageController.dispose();
    _acreageController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(context.tr('register_new_farmer')),
            elevation: 0,
            actions: const [LanguageSwitcher()],
          ),
      body: Column(
        children: [
          _buildStepIndicator(),
          Expanded(
            child: Form(
              key: _formKey,
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (index) {
                  setState(() {
                    _currentStep = index;
                  });
                },
                children: [
                  _buildStep1PersonalDetails(),
                  _buildStep2LocationDetails(),
                  _buildStep3FarmingDetails(),
                ],
              ),
            ),
          ),
          _buildNavigationButtons(),
        ],
      ),
        );
      },
    );
  }

  Widget _buildStepIndicator() {
    return Container(
      padding: AppDimensions.paddingMd,
      color: AppColors.surface,
      child: Row(
        children: [
          _buildStepCircle(0, 'Personal', Icons.person),
          _buildStepLine(0),
          _buildStepCircle(1, 'Location', Icons.location_on),
          _buildStepLine(1),
          _buildStepCircle(2, 'Farming', Icons.agriculture),
        ],
      ),
    );
  }

  Widget _buildStepCircle(int step, String label, IconData icon) {
    final isActive = _currentStep == step;
    final isCompleted = _currentStep > step;

    return Expanded(
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isCompleted || isActive
                  ? AppColors.primary
                  : AppColors.surfaceVariant,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isCompleted ? Icons.check : icon,
              color: isCompleted || isActive
                  ? AppColors.textOnPrimary
                  : AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppDimensions.xs),
          Text(
            label,
            style: AppTextStyles.caption.copyWith(
              color: isActive ? AppColors.primary : AppColors.textSecondary,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepLine(int step) {
    final isCompleted = _currentStep > step;

    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.only(bottom: AppDimensions.lg),
        color: isCompleted ? AppColors.primary : AppColors.divider,
      ),
    );
  }

  // STEP 1: Personal Details
  Widget _buildStep1PersonalDetails() {
    return SingleChildScrollView(
      padding: AppDimensions.paddingMd,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.tr('personal_details'), style: AppTextStyles.h2),
          const SizedBox(height: AppDimensions.sm),
          Text(
            context.tr('personal_details_desc'),
            style: AppTextStyles.bodySecondary,
          ),
          const SizedBox(height: AppDimensions.lg),
          
          // Farmer Name
          TextFormField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: context.tr('farmer_name'),
              hintText: context.tr('enter_full_name'),
              prefixIcon: const Icon(Icons.person),
            ),
            textCapitalization: TextCapitalization.words,
            autovalidateMode: _submittedStep1 
                ? AutovalidateMode.always 
                : AutovalidateMode.disabled,
            validator: Validators.validateName,
          ),
          const SizedBox(height: AppDimensions.md),
          
          // Mobile Number
          TextFormField(
            controller: _mobileController,
            decoration: InputDecoration(
              labelText: context.tr('mobile_number'),
              hintText: context.tr('mobile_hint'),
              prefixIcon: const Icon(Icons.phone),
              prefix: Text(
                '+91 ',
                style: AppTextStyles.input.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            autovalidateMode: _submittedStep1 
                ? AutovalidateMode.always 
                : AutovalidateMode.disabled,
            validator: Validators.validateMobile,
          ),
          const SizedBox(height: AppDimensions.md),
          
          // PIN Code
          TextFormField(
            controller: _pinCodeController,
            decoration: InputDecoration(
              labelText: context.tr('pin_code'),
              hintText: context.tr('pin_hint'),
              prefixIcon: const Icon(Icons.pin_drop),
              suffixIcon: _isLoadingPinCode
                  ? const Padding(
                      padding: EdgeInsets.all(AppDimensions.md),
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : IconButton(
                      icon: const Icon(Icons.search),
                      onPressed: () => _fetchLocationByPinCode(),
                    ),
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(6),
            ],
            autovalidateMode: _submittedStep1 
                ? AutovalidateMode.always 
                : AutovalidateMode.disabled,
            validator: Validators.validatePinCode,
            onChanged: (value) {
              if (value.length == 6) {
                _fetchLocationByPinCode();
              }
            },
          ),
          
          if (_isLoadingPinCode)
            Padding(
              padding: const EdgeInsets.only(top: AppDimensions.sm),
              child: Row(
                children: [
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  const SizedBox(width: AppDimensions.sm),
                  Text(
                    'Fetching location details...',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // STEP 2: Location Details
  Widget _buildStep2LocationDetails() {
    return SingleChildScrollView(
      padding: AppDimensions.paddingMd,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.tr('location_information'), style: AppTextStyles.h2),
          const SizedBox(height: AppDimensions.sm),
          Text(
            context.tr('location_details_desc'),
            style: AppTextStyles.bodySecondary,
          ),
          const SizedBox(height: AppDimensions.lg),
          
          // State
          TextFormField(
            controller: _stateController,
            decoration: InputDecoration(
              labelText: context.tr('state'),
              prefixIcon: const Icon(Icons.map),
              suffixIcon: !_isLocationFieldsEnabled
                  ? const Icon(Icons.lock, size: 20)
                  : null,
            ),
            enabled: _isLocationFieldsEnabled,
            autovalidateMode: _submittedStep2 
                ? AutovalidateMode.always 
                : AutovalidateMode.disabled,
            validator: (value) => Validators.validateRequired(value, 'State'),
          ),
          const SizedBox(height: AppDimensions.md),
          
          // District
          TextFormField(
            controller: _districtController,
            decoration: InputDecoration(
              labelText: context.tr('district'),
              prefixIcon: const Icon(Icons.location_city),
              suffixIcon: !_isLocationFieldsEnabled
                  ? const Icon(Icons.lock, size: 20)
                  : null,
            ),
            enabled: _isLocationFieldsEnabled,
            autovalidateMode: _submittedStep2 
                ? AutovalidateMode.always 
                : AutovalidateMode.disabled,
            validator: (value) => Validators.validateRequired(value, 'District'),
          ),
          const SizedBox(height: AppDimensions.md),
          
          // Taluka
          TextFormField(
            controller: _talukaController,
            decoration: InputDecoration(
              labelText: context.tr('taluka'),
              prefixIcon: const Icon(Icons.domain),
              suffixIcon: !_isLocationFieldsEnabled
                  ? const Icon(Icons.lock, size: 20)
                  : null,
            ),
            enabled: _isLocationFieldsEnabled,
            autovalidateMode: _submittedStep2 
                ? AutovalidateMode.always 
                : AutovalidateMode.disabled,
            validator: (value) => Validators.validateRequired(value, 'Taluka'),
          ),
          const SizedBox(height: AppDimensions.md),
          
          // Village
          if (_villages.isNotEmpty)
            DropdownButtonFormField<String>(
              value: _villageController.text.isEmpty ? null : _villageController.text,
              decoration: InputDecoration(
                labelText: context.tr('village'),
                prefixIcon: const Icon(Icons.home),
              ),
              items: _villages.map((village) {
                return DropdownMenuItem(
                  value: village,
                  child: Text(village),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _villageController.text = value ?? '';
                });
              },
              autovalidateMode: _submittedStep2 
                  ? AutovalidateMode.always 
                  : AutovalidateMode.disabled,
              validator: (value) => Validators.validateRequired(value, 'Village'),
            )
          else
            TextFormField(
              controller: _villageController,
              decoration: InputDecoration(
                labelText: context.tr('village'),
                hintText: context.tr('enter_village'),
                prefixIcon: const Icon(Icons.home),
              ),
              textCapitalization: TextCapitalization.words,
              autovalidateMode: _submittedStep2 
                  ? AutovalidateMode.always 
                  : AutovalidateMode.disabled,
              validator: (value) => Validators.validateRequired(value, 'Village'),
            ),
          
          if (!_isLocationFieldsEnabled && _stateController.text.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: AppDimensions.md),
              child: Container(
                padding: AppDimensions.paddingSm,
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  borderRadius: AppDimensions.borderRadiusSm,
                  border: Border.all(color: AppColors.success.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle, color: AppColors.success, size: 20),
                    const SizedBox(width: AppDimensions.sm),
                    Expanded(
                      child: Text(
                        'Location auto-filled from PIN code',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.success,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  // STEP 3: Farming Details
  Widget _buildStep3FarmingDetails() {
    return SingleChildScrollView(
      padding: AppDimensions.paddingMd,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.tr('farm_crop_details'), style: AppTextStyles.h2),
          const SizedBox(height: AppDimensions.sm),
          Text(
            context.tr('farming_details_desc'),
            style: AppTextStyles.bodySecondary,
          ),
          const SizedBox(height: AppDimensions.lg),
          
          // Crop Name
          DropdownButtonFormField<String>(
            value: _selectedCrop,
            decoration: InputDecoration(
              labelText: context.tr('crop_name'),
              prefixIcon: const Icon(Icons.grass),
            ),
            items: AppConstants.commonCrops.map((crop) {
              return DropdownMenuItem(
                value: crop,
                child: Text(crop),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedCrop = value;
              });
            },
            validator: (value) => Validators.validateRequired(value, 'Crop'),
          ),
          const SizedBox(height: AppDimensions.md),
          
          // Acreage
          TextFormField(
            controller: _acreageController,
            decoration: InputDecoration(
              labelText: context.tr('acreage'),
              hintText: context.tr('acreage_hint'),
              prefixIcon: const Icon(Icons.square_foot),
              suffixText: context.tr('acres'),
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
            ],
            validator: Validators.validateAcreage,
          ),
          const SizedBox(height: AppDimensions.md),
          
          // Harvesting Date
          InkWell(
            onTap: () => _selectHarvestingDate(),
            child: InputDecorator(
              decoration: InputDecoration(
                labelText: context.tr('harvesting_date'),
                prefixIcon: const Icon(Icons.calendar_today),
              ),
              child: Text(
                _harvestingDate == null
                    ? context.tr('select_date')
                    : DateFormat('dd MMM yyyy').format(_harvestingDate!),
                style: _harvestingDate == null
                    ? AppTextStyles.inputHint
                    : AppTextStyles.input,
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.lg),
          
          // Distance Calculation
          Container(
            padding: AppDimensions.paddingMd,
            decoration: BoxDecoration(
              color: AppColors.accentContainer,
              borderRadius: AppDimensions.borderRadiusMd,
              border: Border.all(color: AppColors.accent.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.navigation, color: AppColors.accent),
                    const SizedBox(width: AppDimensions.sm),
                    Text(
                      'Distance from APMC Market',
                      style: AppTextStyles.bodyLargeBold,
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.sm),
                if (_isCalculatingDistance)
                  Row(
                    children: [
                      const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      const SizedBox(width: AppDimensions.sm),
                      Text(
                        'Fetching your location...',
                        style: AppTextStyles.caption,
                      ),
                    ],
                  )
                else if (_distanceFromApmc != null)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        LocationService.instance.formatDistance(_distanceFromApmc!),
                        style: AppTextStyles.statNumber.copyWith(
                          color: AppColors.accent,
                          fontSize: 32,
                        ),
                      ),
                      Text(
                        'from ${AppConstants.apmcName}',
                        style: AppTextStyles.caption,
                      ),
                    ],
                  )
                else
                  ElevatedButton.icon(
                    onPressed: () => _calculateDistance(),
                    icon: const Icon(Icons.my_location),
                    label: const Text('Calculate Distance'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accent,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: AppDimensions.paddingMd,
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: () => _previousStep(),
                child: const Text('Back'),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: AppDimensions.md),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: () => _nextStep(),
              child: Text(_currentStep == 2 ? 'Submit' : 'Next'),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _fetchLocationByPinCode() async {
    final pinCode = _pinCodeController.text.trim();
    
    if (pinCode.length != 6) return;

    setState(() {
      _isLoadingPinCode = true;
    });

    try {
      final result = await PinCodeService.instance.getLocationDetails(pinCode);

      if (result['success']) {
        setState(() {
          _stateController.text = result['state'];
          _districtController.text = result['district'];
          _talukaController.text = result['taluka'];
          _villages = List<String>.from(result['villages']);
          _isLocationFieldsEnabled = false;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Location details fetched successfully'),
              backgroundColor: AppColors.success,
            ),
          );
        }
      } else {
        setState(() {
          _isLocationFieldsEnabled = true;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(result['message']),
              backgroundColor: AppColors.warning,
              action: SnackBarAction(
                label: 'OK',
                textColor: AppColors.textOnPrimary,
                onPressed: () {},
              ),
            ),
          );
        }
      }
    } finally {
      setState(() {
        _isLoadingPinCode = false;
      });
    }
  }

  Future<void> _calculateDistance() async {
    setState(() {
      _isCalculatingDistance = true;
    });

    try {
      final distance = await LocationService.instance.getDistanceFromApmc();

      if (distance != null) {
        setState(() {
          _distanceFromApmc = distance;
        });
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not get location. Please enable GPS.'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    } finally {
      setState(() {
        _isCalculatingDistance = false;
      });
    }
  }

  Future<void> _selectHarvestingDate() async {
    final now = DateTime.now();
    final firstDate = now;
    final lastDate = DateTime(now.year + 2);

    final picked = await showDatePicker(
      context: context,
      initialDate: _harvestingDate ?? now.add(const Duration(days: 30)),
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _harvestingDate = picked;
      });
    }
  }

  bool _submittedStep1 = false;
  bool _submittedStep2 = false;

  void _previousStep() {
    if (_currentStep > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _nextStep() {
    if (_currentStep == 0) {
      setState(() => _submittedStep1 = true);
      if (_validateStep1()) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    } else if (_currentStep == 1) {
      setState(() => _submittedStep2 = true);
      if (_validateStep2()) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
        // Auto-calculate distance when moving to step 3
        if (_distanceFromApmc == null) {
          _calculateDistance();
        }
      }
    } else if (_currentStep == 2) {
      _submitForm();
    }
  }

  bool _validateStep1() {
    return Validators.validateName(_nameController.text) == null &&
        Validators.validateMobile(_mobileController.text) == null &&
        Validators.validatePinCode(_pinCodeController.text) == null;
  }

  bool _validateStep2() {
    return Validators.validateRequired(_stateController.text, 'State') == null &&
        Validators.validateRequired(_districtController.text, 'District') == null &&
        Validators.validateRequired(_talukaController.text, 'Taluka') == null &&
        Validators.validateRequired(_villageController.text, 'Village') == null;
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedCrop == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a crop')),
      );
      return;
    }

    if (_harvestingDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select harvesting date')),
      );
      return;
    }

    if (_distanceFromApmc == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please calculate distance from APMC')),
      );
      return;
    }

    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    try {
      final farmer = FarmerModel(
        farmerName: _nameController.text.trim(),
        mobileNumber: Validators.cleanMobileNumber(_mobileController.text),
        pinCode: _pinCodeController.text.trim(),
        state: _stateController.text.trim(),
        district: _districtController.text.trim(),
        taluka: _talukaController.text.trim(),
        village: _villageController.text.trim(),
        cropName: _selectedCrop!,
        acreage: double.parse(_acreageController.text),
        harvestingDate: _harvestingDate!,
        distanceFromApmc: _distanceFromApmc!,
      );

      final provider = Provider.of<FarmerProvider>(context, listen: false);
      final success = await provider.addFarmer(farmer);

      // Close loading
      if (mounted) Navigator.pop(context);

      if (success) {
        if (mounted) {
          // Navigate to success screen
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => SuccessScreen(farmer: farmer),
            ),
          );
        }
      } else {
        if (mounted) {
          final errorMsg = provider.error ?? 'Failed to register farmer';
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(errorMsg),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    } catch (e) {
      // Close loading
      if (mounted) Navigator.pop(context);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }
}

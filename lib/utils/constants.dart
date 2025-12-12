/// Application-wide constants
class AppConstants {
  // App Information
  static const String appName = 'FarmConnect';
  static const String appTagline = 'Empowering Farmers, Growing Together';
  static const String appVersion = '1.0.0';

  // APMC Market Location (Kalmeshwar APMC Market, Nagpur)
  static const double apmcLatitude = 21.2400895;
  static const double apmcLongitude = 78.9009647;
  static const String apmcName = 'Kalmeshwar APMC Market, Nagpur';

  // API Endpoints
  static const String pinCodeApiBase = 'https://api.postalpincode.in/pincode';

  // Database
  static const String databaseName = 'farm_connect.db';
  static const int databaseVersion = 2;
  static const String farmersTable = 'farmers';
  static const String usersTable = 'users';

  // SharedPreferences Keys
  static const String keyFirstLaunch = 'first_launch';
  static const String keyOnboardingComplete = 'onboarding_complete';
  static const String keyLastSync = 'last_sync';

  // Validation Constants
  static const int minNameLength = 3;
  static const int maxNameLength = 100;
  static const int mobileNumberLength = 10;
  static const int pinCodeLength = 6;
  static const double minAcreage = 0.1;
  static const double maxAcreage = 10000.0;

  // Pagination
  static const int farmersPerPage = 20;
  static const int maxSearchResults = 100;

  // Timeouts
  static const int apiTimeoutSeconds = 30;
  static const int locationTimeoutSeconds = 10;

  // Common Crops List
  static const List<String> commonCrops = [
    'Wheat',
    'Rice',
    'Corn (Maize)',
    'Cotton',
    'Sugarcane',
    'Soybean',
    'Potato',
    'Tomato',
    'Onion',
    'Groundnut',
    'Chickpea',
    'Pigeon Pea',
    'Sunflower',
    'Mustard',
    'Barley',
    'Millet',
    'Sorghum',
    'Pulses',
    'Vegetables',
    'Fruits',
    'Other',
  ];

  // Error Messages
  static const String errorNoInternet = 'No internet connection. Please check your network.';
  static const String errorApiTimeout = 'Request timed out. Please try again.';
  static const String errorLocationPermission = 'Location permission denied. Please enable it in settings.';
  static const String errorLocationDisabled = 'Location services are disabled. Please enable GPS.';
  static const String errorPinCodeNotFound = 'PIN code not found. Please enter details manually.';
  static const String errorGeneric = 'Something went wrong. Please try again.';
  static const String errorDatabaseSave = 'Failed to save data. Please try again.';
  static const String errorDatabaseLoad = 'Failed to load data. Please try again.';

  // Success Messages
  static const String successFarmerRegistered = 'Farmer registered successfully!';
  static const String successFarmerUpdated = 'Farmer details updated successfully!';
  static const String successFarmerDeleted = 'Farmer deleted successfully!';
  static const String successDataExported = 'Data exported successfully!';

  // Info Messages
  static const String infoNoFarmers = 'No farmers registered yet';
  static const String infoNoSearchResults = 'No results found';
  static const String infoLocationFetching = 'Fetching your location...';
  static const String infoPinCodeFetching = 'Fetching location details...';

  // Date Formats
  static const String dateFormatDisplay = 'dd MMM yyyy';
  static const String dateFormatDatabase = 'yyyy-MM-dd';
  static const String dateTimeFormatDisplay = 'dd MMM yyyy, hh:mm a';
  static const String dateTimeFormatDatabase = 'yyyy-MM-dd HH:mm:ss';

  // Regular Expressions
  static final RegExp mobileRegex = RegExp(r'^[6-9]\d{9}$');
  static final RegExp pinCodeRegex = RegExp(r'^\d{6}$');
  static final RegExp nameRegex = RegExp(r'^[a-zA-Z\s]+$');
  static final RegExp numberRegex = RegExp(r'^\d+\.?\d*$');
}

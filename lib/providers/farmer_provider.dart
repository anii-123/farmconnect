import 'package:flutter/foundation.dart';
import '../models/farmer_model.dart';
import '../services/database_helper.dart';

/// Provider for managing farmer data state
class FarmerProvider extends ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  List<FarmerModel> _farmers = [];
  List<FarmerModel> _filteredFarmers = [];
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';
  String? _selectedCrop;
  String? _selectedVillage;
  String? _selectedDistance;

  // Getters
  List<FarmerModel> get farmers => _searchQuery.isEmpty && _selectedCrop == null && _selectedVillage == null && _selectedDistance == null
      ? _farmers
      : _filteredFarmers;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;
  String? get selectedCrop => _selectedCrop;
  String? get selectedVillage => _selectedVillage;
  String? get selectedDistance => _selectedDistance;
  int get farmersCount => _farmers.length;

  /// Load all farmers from database
  Future<void> loadFarmers() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      print('📥 [FarmerProvider] Loading farmers...');
      _farmers = await _dbHelper.getAllFarmers().timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          print('⚠️ [FarmerProvider] Load farmers timed out');
          return []; // Return empty list on timeout
        },
      );
      _filteredFarmers = _farmers;
      _isLoading = false;
      print('✅ [FarmerProvider] Loaded ${_farmers.length} farmers');
      notifyListeners();
    } catch (e) {
      print('❌ [FarmerProvider] Error loading farmers: $e');
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Add a new farmer
  Future<bool> addFarmer(FarmerModel farmer) async {
    try {
      print('🌾 [FarmerProvider] Adding farmer: ${farmer.farmerName}');
      // Add timeout to prevent infinite loading
      final id = await _dbHelper.insertFarmer(farmer).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          print('⚠️ [FarmerProvider] Database insert timed out');
          throw Exception('Database operation timed out');
        },
      );
      
      print('✅ [FarmerProvider] Farmer added with ID: $id');
      if (id > 0) {
        await loadFarmers();
        return true;
      }
      return false;
    } catch (e) {
      print('❌ [FarmerProvider] Error adding farmer: $e');
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Update existing farmer
  Future<bool> updateFarmer(FarmerModel farmer) async {
    try {
      final result = await _dbHelper.updateFarmer(farmer);
      if (result > 0) {
        await loadFarmers();
        return true;
      }
      return false;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Delete farmer
  Future<bool> deleteFarmer(int id) async {
    try {
      final result = await _dbHelper.deleteFarmer(id);
      if (result > 0) {
        await loadFarmers();
        return true;
      }
      return false;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Search farmers
  Future<void> searchFarmers(String query) async {
    _searchQuery = query;

    if (query.isEmpty) {
      _filteredFarmers = _farmers;
    } else {
      _filteredFarmers = await _dbHelper.searchFarmers(query);
    }

    notifyListeners();
  }

  /// Filter by crop
  Future<void> filterByCrop(String? cropName) async {
    _selectedCrop = cropName;

    if (cropName == null || cropName.isEmpty) {
      _filteredFarmers = _farmers;
    } else {
      _filteredFarmers = await _dbHelper.getFarmersByCrop(cropName);
    }

    notifyListeners();
  }

  /// Filter by village
  Future<void> filterByVillage(String? village) async {
    _selectedVillage = village;

    if (village == null || village.isEmpty) {
      _filteredFarmers = _farmers;
    } else {
      _filteredFarmers = await _dbHelper.getFarmersByVillage(village);
    }

    notifyListeners();
  }

  /// Filter by distance category
  void filterByDistance(String? category) {
    _selectedDistance = category;
    _applyfilters();
  }

  void _applyfilters() {
    // Start with all farmers
    var result = _farmers;

    // Filter by crop
    if (_selectedCrop != null) {
      result = result.where((f) => f.cropName == _selectedCrop).toList();
    }

    // Filter by village
    if (_selectedVillage != null) {
      result = result.where((f) => f.village == _selectedVillage).toList();
    }

    // Filter by distance
    if (_selectedDistance != null) {
      result = result.where((f) {
        final dist = f.distanceFromApmc;
        if (_selectedDistance == 'Nearby') return dist < 50;
        if (_selectedDistance == 'Moderate') return dist >= 50 && dist <= 100;
        if (_selectedDistance == 'Far') return dist > 100;
        return true;
      }).toList();
    }

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      result = result.where((f) {
        return f.farmerName.toLowerCase().contains(query) ||
            f.village.toLowerCase().contains(query) ||
            f.cropName.toLowerCase().contains(query);
      }).toList();
    }

    _filteredFarmers = result;
    notifyListeners();
  }

  /// Clear all filters
  void clearFilters() {
    _searchQuery = '';
    _selectedCrop = null;
    _selectedVillage = null;
    _selectedDistance = null;
    _filteredFarmers = _farmers;
    notifyListeners();
  }

  /// Get statistics
  Future<Map<String, dynamic>> getStatistics() async {
    try {
      final totalCount = await _dbHelper.getFarmersCount();
      final todaysFarmers = await _dbHelper.getTodaysFarmers();
      final totalAcreage = await _dbHelper.getTotalAcreage();

      return {
        'totalFarmers': totalCount,
        'todaysRegistrations': todaysFarmers.length,
        'totalAcreage': totalAcreage,
      };
    } catch (e) {
      return {
        'totalFarmers': 0,
        'todaysRegistrations': 0,
        'totalAcreage': 0.0,
      };
    }
  }

  /// Get unique crops for filter
  Future<List<String>> getUniqueCrops() async {
    return await _dbHelper.getUniqueCrops();
  }

  /// Get unique villages for filter
  Future<List<String>> getUniqueVillages() async {
    return await _dbHelper.getUniqueVillages();
  }

  /// Get recent farmers (last 5)
  List<FarmerModel> getRecentFarmers({int limit = 5}) {
    return _farmers.take(limit).toList();
  }

  /// Sort farmers
  void sortFarmers(String sortBy) {
    switch (sortBy) {
      case 'name_asc':
        _filteredFarmers.sort((a, b) => a.farmerName.compareTo(b.farmerName));
        break;
      case 'name_desc':
        _filteredFarmers.sort((a, b) => b.farmerName.compareTo(a.farmerName));
        break;
      case 'distance_asc':
        _filteredFarmers.sort((a, b) => a.distanceFromApmc.compareTo(b.distanceFromApmc));
        break;
      case 'distance_desc':
        _filteredFarmers.sort((a, b) => b.distanceFromApmc.compareTo(a.distanceFromApmc));
        break;
      case 'date_newest':
        _filteredFarmers.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case 'date_oldest':
        _filteredFarmers.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        break;
      case 'acreage_high':
        _filteredFarmers.sort((a, b) => b.acreage.compareTo(a.acreage));
        break;
      case 'acreage_low':
        _filteredFarmers.sort((a, b) => a.acreage.compareTo(b.acreage));
        break;
    }
    notifyListeners();
  }
}

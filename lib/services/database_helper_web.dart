import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/farmer_model.dart';

/// Web-specific database implementation using SharedPreferences
class DatabaseHelperWeb {
  static final DatabaseHelperWeb instance = DatabaseHelperWeb._init();
  static const String _farmersKey = 'farmers_list';
  static const String _counterKey = 'farmer_id_counter';

  DatabaseHelperWeb._init();

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  /// Insert a new farmer
  Future<int> insertFarmer(FarmerModel farmer) async {
    print('🌐 [DatabaseHelperWeb] Inserting farmer: ${farmer.farmerName}');
    final prefs = await _prefs;
    
    // Get current farmers
    final farmers = await getAllFarmers();
    
    // Generate new ID
    final counter = prefs.getInt(_counterKey) ?? 0;
    final newId = counter + 1;
    await prefs.setInt(_counterKey, newId);
    
    // Add new farmer with ID
    final newFarmer = farmer.copyWith(id: newId);
    farmers.add(newFarmer);
    
    // Save back to storage
    await _saveFarmers(farmers);
    
    print('✅ [DatabaseHelperWeb] Farmer inserted with ID: $newId');
    return newId;
  }

  /// Get all farmers
  Future<List<FarmerModel>> getAllFarmers() async {
    print('📥 [DatabaseHelperWeb] Loading all farmers');
    final prefs = await _prefs;
    final jsonString = prefs.getString(_farmersKey);
    
    if (jsonString == null || jsonString.isEmpty) {
      print('ℹ️ [DatabaseHelperWeb] No farmers found');
      return [];
    }
    
    try {
      final List<dynamic> jsonList = json.decode(jsonString);
      final farmers = jsonList.map((json) => FarmerModel.fromMap(json as Map<String, dynamic>)).toList();
      print('✅ [DatabaseHelperWeb] Loaded ${farmers.length} farmers');
      return farmers;
    } catch (e) {
      print('❌ [DatabaseHelperWeb] Error loading farmers: $e');
      return [];
    }
  }

  /// Save farmers list
  Future<void> _saveFarmers(List<FarmerModel> farmers) async {
    final prefs = await _prefs;
    final jsonList = farmers.map((f) => f.toMap()).toList();
    final jsonString = json.encode(jsonList);
    await prefs.setString(_farmersKey, jsonString);
  }

  /// Get farmer by ID
  Future<FarmerModel?> getFarmerById(int id) async {
    final farmers = await getAllFarmers();
    try {
      return farmers.firstWhere((f) => f.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Search farmers
  Future<List<FarmerModel>> searchFarmers(String query) async {
    final farmers = await getAllFarmers();
    final lowerQuery = query.toLowerCase();
    return farmers.where((f) =>
      f.farmerName.toLowerCase().contains(lowerQuery) ||
      f.village.toLowerCase().contains(lowerQuery) ||
      f.cropName.toLowerCase().contains(lowerQuery) ||
      f.mobileNumber.contains(query)
    ).toList();
  }

  /// Filter by crop
  Future<List<FarmerModel>> getFarmersByCrop(String cropName) async {
    final farmers = await getAllFarmers();
    return farmers.where((f) => f.cropName == cropName).toList();
  }

  /// Filter by village
  Future<List<FarmerModel>> getFarmersByVillage(String village) async {
    final farmers = await getAllFarmers();
    return farmers.where((f) => f.village == village).toList();
  }

  /// Get today's farmers
  Future<List<FarmerModel>> getTodaysFarmers() async {
    final farmers = await getAllFarmers();
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    
    return farmers.where((f) =>
      f.createdAt.isAfter(startOfDay) && f.createdAt.isBefore(endOfDay)
    ).toList();
  }

  /// Get farmers count
  Future<int> getFarmersCount() async {
    final farmers = await getAllFarmers();
    return farmers.length;
  }

  /// Get total acreage
  Future<double> getTotalAcreage() async {
    final farmers = await getAllFarmers();
    return farmers.fold<double>(0.0, (sum, f) => sum + f.acreage);
  }

  /// Get unique crops
  Future<List<String>> getUniqueCrops() async {
    final farmers = await getAllFarmers();
    final crops = farmers.map((f) => f.cropName).toSet().toList();
    crops.sort();
    return crops;
  }

  /// Get unique villages
  Future<List<String>> getUniqueVillages() async {
    final farmers = await getAllFarmers();
    final villages = farmers.map((f) => f.village).toSet().toList();
    villages.sort();
    return villages;
  }

  /// Update farmer
  Future<int> updateFarmer(FarmerModel farmer) async {
    final farmers = await getAllFarmers();
    final index = farmers.indexWhere((f) => f.id == farmer.id);
    
    if (index == -1) return 0;
    
    farmers[index] = farmer.copyWith(updatedAt: DateTime.now());
    await _saveFarmers(farmers);
    return 1;
  }

  /// Delete farmer
  Future<int> deleteFarmer(int id) async {
    final farmers = await getAllFarmers();
    final initialLength = farmers.length;
    farmers.removeWhere((f) => f.id == id);
    
    if (farmers.length < initialLength) {
      await _saveFarmers(farmers);
      return 1;
    }
    return 0;
  }

  /// Delete all farmers
  Future<int> deleteAllFarmers() async {
    final prefs = await _prefs;
    await prefs.remove(_farmersKey);
    await prefs.remove(_counterKey);
    return 1;
  }

  /// Close (no-op for web)
  Future<void> close() async {
    // Nothing to close for SharedPreferences
  }
}

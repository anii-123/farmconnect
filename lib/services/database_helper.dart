import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../models/farmer_model.dart';
import '../models/user_model.dart';
import '../utils/constants.dart';
import 'database_helper_web.dart';

/// SQLite database helper for farmer data storage
/// Uses SharedPreferences on web, SQLite on mobile
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;
  static DatabaseHelperWeb? _webHelper;

  DatabaseHelper._init();

  /// Get database instance (mobile only)
  Future<Database> get database async {
    if (kIsWeb) {
      throw UnsupportedError('Use web helper on web platform');
    }
    
    if (_database != null) return _database!;
    _database = await _initDB(AppConstants.databaseName);
    return _database!;
  }

  /// Get web helper instance
  DatabaseHelperWeb get webHelper {
    _webHelper ??= DatabaseHelperWeb.instance;
    return _webHelper!;
  }

  /// Initialize database (mobile only)
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  /// Create database tables
  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const realType = 'REAL NOT NULL';
    const textTypeNullable = 'TEXT';
    const realTypeNullable = 'REAL';

    await db.execute('''
      CREATE TABLE ${AppConstants.farmersTable} (
        id $idType,
        farmer_name $textType,
        mobile_number $textType,
        pin_code $textType,
        state $textType,
        district $textType,
        taluka $textType,
        village $textType,
        crop_name $textType,
        acreage $realType,
        harvesting_date $textType,
        distance_from_apmc $realType,
        latitude $realTypeNullable,
        longitude $realTypeNullable,
        created_at $textType,
        updated_at $textType
      )
    ''');

    await db.execute('''
      CREATE TABLE ${AppConstants.usersTable} (
        id $idType,
        name $textType,
        email $textType,
        phone $textType,
        password $textType,
        designation $textType,
        employee_id $textType
      )
    ''');

    // Create indexes for better query performance
    await db.execute('''
      CREATE INDEX idx_farmer_name ON ${AppConstants.farmersTable}(farmer_name)
    ''');

    await db.execute('''
      CREATE INDEX idx_village ON ${AppConstants.farmersTable}(village)
    ''');

    await db.execute('''
      CREATE INDEX idx_crop_name ON ${AppConstants.farmersTable}(crop_name)
    ''');
  }

  /// Upgrade database schema
  Future<void> _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
      const textType = 'TEXT NOT NULL';
      
      await db.execute('''
        CREATE TABLE IF NOT EXISTS ${AppConstants.usersTable} (
          id $idType,
          name $textType,
          email $textType,
          phone $textType,
          password $textType,
          designation $textType,
          employee_id $textType
        )
      ''');
    }
  }

  /// Insert a new farmer
  Future<int> insertFarmer(FarmerModel farmer) async {
    if (kIsWeb) {
      return await webHelper.insertFarmer(farmer);
    }
    final db = await database;
    return await db.insert(
      AppConstants.farmersTable,
      farmer.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Get all farmers
  Future<List<FarmerModel>> getAllFarmers() async {
    if (kIsWeb) {
      return await webHelper.getAllFarmers();
    }
    final db = await database;
    final result = await db.query(
      AppConstants.farmersTable,
      orderBy: 'created_at DESC',
    );

    return result.map((map) => FarmerModel.fromMap(map)).toList();
  }

  /// Get farmer by ID
  Future<FarmerModel?> getFarmerById(int id) async {
    if (kIsWeb) {
      return await webHelper.getFarmerById(id);
    }
    final db = await database;
    final result = await db.query(
      AppConstants.farmersTable,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) return null;
    return FarmerModel.fromMap(result.first);
  }

  /// Search farmers by name, village, or crop
  Future<List<FarmerModel>> searchFarmers(String query) async {
    if (kIsWeb) {
      return await webHelper.searchFarmers(query);
    }
    final db = await database;
    final result = await db.query(
      AppConstants.farmersTable,
      where: '''
        farmer_name LIKE ? OR 
        village LIKE ? OR 
        crop_name LIKE ? OR
        mobile_number LIKE ?
      ''',
      whereArgs: ['%$query%', '%$query%', '%$query%', '%$query%'],
      orderBy: 'created_at DESC',
      limit: AppConstants.maxSearchResults,
    );

    return result.map((map) => FarmerModel.fromMap(map)).toList();
  }

  /// Filter farmers by crop
  Future<List<FarmerModel>> getFarmersByCrop(String cropName) async {
    if (kIsWeb) {
      return await webHelper.getFarmersByCrop(cropName);
    }
    final db = await database;
    final result = await db.query(
      AppConstants.farmersTable,
      where: 'crop_name = ?',
      whereArgs: [cropName],
      orderBy: 'created_at DESC',
    );

    return result.map((map) => FarmerModel.fromMap(map)).toList();
  }

  /// Filter farmers by village
  Future<List<FarmerModel>> getFarmersByVillage(String village) async {
    if (kIsWeb) {
      return await webHelper.getFarmersByVillage(village);
    }
    final db = await database;
    final result = await db.query(
      AppConstants.farmersTable,
      where: 'village = ?',
      whereArgs: [village],
      orderBy: 'created_at DESC',
    );

    return result.map((map) => FarmerModel.fromMap(map)).toList();
  }

  /// Get farmers registered today
  Future<List<FarmerModel>> getTodaysFarmers() async {
    if (kIsWeb) {
      return await webHelper.getTodaysFarmers();
    }
    final db = await database;
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final result = await db.query(
      AppConstants.farmersTable,
      where: 'created_at >= ? AND created_at < ?',
      whereArgs: [
        startOfDay.toIso8601String(),
        endOfDay.toIso8601String(),
      ],
      orderBy: 'created_at DESC',
    );

    return result.map((map) => FarmerModel.fromMap(map)).toList();
  }

  /// Get total count of farmers
  Future<int> getFarmersCount() async {
    if (kIsWeb) {
      return await webHelper.getFarmersCount();
    }
    final db = await database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM ${AppConstants.farmersTable}',
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Get total acreage
  Future<double> getTotalAcreage() async {
    if (kIsWeb) {
      return await webHelper.getTotalAcreage();
    }
    final db = await database;
    final result = await db.rawQuery(
      'SELECT SUM(acreage) as total FROM ${AppConstants.farmersTable}',
    );
    return (result.first['total'] as num?)?.toDouble() ?? 0.0;
  }

  /// Get unique crops
  Future<List<String>> getUniqueCrops() async {
    if (kIsWeb) {
      return await webHelper.getUniqueCrops();
    }
    final db = await database;
    final result = await db.rawQuery(
      'SELECT DISTINCT crop_name FROM ${AppConstants.farmersTable} ORDER BY crop_name',
    );
    return result.map((row) => row['crop_name'] as String).toList();
  }

  /// Get unique villages
  Future<List<String>> getUniqueVillages() async {
    if (kIsWeb) {
      return await webHelper.getUniqueVillages();
    }
    final db = await database;
    final result = await db.rawQuery(
      'SELECT DISTINCT village FROM ${AppConstants.farmersTable} ORDER BY village',
    );
    return result.map((row) => row['village'] as String).toList();
  }

  /// Update farmer
  Future<int> updateFarmer(FarmerModel farmer) async {
    if (kIsWeb) {
      return await webHelper.updateFarmer(farmer);
    }
    final db = await database;
    return await db.update(
      AppConstants.farmersTable,
      farmer.copyWith(updatedAt: DateTime.now()).toMap(),
      where: 'id = ?',
      whereArgs: [farmer.id],
    );
  }

  /// Delete farmer
  Future<int> deleteFarmer(int id) async {
    if (kIsWeb) {
      return await webHelper.deleteFarmer(id);
    }
    final db = await database;
    return await db.delete(
      AppConstants.farmersTable,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Delete all farmers (for testing)
  Future<int> deleteAllFarmers() async {
    if (kIsWeb) {
      return await webHelper.deleteAllFarmers();
    }
    final db = await database;
    return await db.delete(AppConstants.farmersTable);
  }

  /// Close database
  Future<void> close() async {
    if (kIsWeb) {
      return await webHelper.close();
    }
    final db = await database;
    await db.close();
  }

  // User Methods

  Future<int> insertUser(UserModel user) async {
    if (kIsWeb) return 1; // Mock web

    final db = await database;
    return await db.insert(AppConstants.usersTable, user.toMap());
  }

  Future<UserModel?> getUser(String email, String password) async {
    if (kIsWeb) return null; // Mock web

    final db = await database;
    final maps = await db.query(
      AppConstants.usersTable,
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    } else {
      return null;
    }
  }

  Future<bool> checkUserExists(String email) async {
    if (kIsWeb) return false;
    final db = await database;
    final maps = await db.query(
      AppConstants.usersTable,
      where: 'email = ?',
      whereArgs: [email],
    );
    return maps.isNotEmpty;
  }
}

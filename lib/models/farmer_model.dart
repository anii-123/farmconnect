/// Farmer data model
class FarmerModel {
  final int? id;
  final String farmerName;
  final String mobileNumber;
  final String pinCode;
  final String state;
  final String district;
  final String taluka;
  final String village;
  final String cropName;
  final double acreage;
  final DateTime harvestingDate;
  final double distanceFromApmc;
  final double? latitude;
  final double? longitude;
  final DateTime createdAt;
  final DateTime updatedAt;

  FarmerModel({
    this.id,
    required this.farmerName,
    required this.mobileNumber,
    required this.pinCode,
    required this.state,
    required this.district,
    required this.taluka,
    required this.village,
    required this.cropName,
    required this.acreage,
    required this.harvestingDate,
    required this.distanceFromApmc,
    this.latitude,
    this.longitude,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  /// Convert model to map for database storage
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'farmer_name': farmerName,
      'mobile_number': mobileNumber,
      'pin_code': pinCode,
      'state': state,
      'district': district,
      'taluka': taluka,
      'village': village,
      'crop_name': cropName,
      'acreage': acreage,
      'harvesting_date': harvestingDate.toIso8601String(),
      'distance_from_apmc': distanceFromApmc,
      'latitude': latitude,
      'longitude': longitude,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  /// Create model from database map
  factory FarmerModel.fromMap(Map<String, dynamic> map) {
    return FarmerModel(
      id: map['id'] as int?,
      farmerName: map['farmer_name'] as String,
      mobileNumber: map['mobile_number'] as String,
      pinCode: map['pin_code'] as String,
      state: map['state'] as String,
      district: map['district'] as String,
      taluka: map['taluka'] as String,
      village: map['village'] as String,
      cropName: map['crop_name'] as String,
      acreage: map['acreage'] as double,
      harvestingDate: DateTime.parse(map['harvesting_date'] as String),
      distanceFromApmc: map['distance_from_apmc'] as double,
      latitude: map['latitude'] as double?,
      longitude: map['longitude'] as double?,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  /// Create a copy with updated fields
  FarmerModel copyWith({
    int? id,
    String? farmerName,
    String? mobileNumber,
    String? pinCode,
    String? state,
    String? district,
    String? taluka,
    String? village,
    String? cropName,
    double? acreage,
    DateTime? harvestingDate,
    double? distanceFromApmc,
    double? latitude,
    double? longitude,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FarmerModel(
      id: id ?? this.id,
      farmerName: farmerName ?? this.farmerName,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      pinCode: pinCode ?? this.pinCode,
      state: state ?? this.state,
      district: district ?? this.district,
      taluka: taluka ?? this.taluka,
      village: village ?? this.village,
      cropName: cropName ?? this.cropName,
      acreage: acreage ?? this.acreage,
      harvestingDate: harvestingDate ?? this.harvestingDate,
      distanceFromApmc: distanceFromApmc ?? this.distanceFromApmc,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'FarmerModel(id: $id, name: $farmerName, mobile: $mobileNumber, village: $village, crop: $cropName)';
  }
}

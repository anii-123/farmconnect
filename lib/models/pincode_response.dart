/// PIN code API response model
class PinCodeResponse {
  final String status;
  final List<PostOffice> postOffices;
  final String? message;

  PinCodeResponse({
    required this.status,
    required this.postOffices,
    this.message,
  });

  /// Parse from API JSON response
  factory PinCodeResponse.fromJson(List<dynamic> json) {
    if (json.isEmpty) {
      return PinCodeResponse(
        status: 'Error',
        postOffices: [],
        message: 'No data found',
      );
    }

    final data = json[0] as Map<String, dynamic>;
    final status = data['Status'] as String? ?? 'Error';
    final message = data['Message'] as String?;

    if (status != 'Success') {
      return PinCodeResponse(
        status: status,
        postOffices: [],
        message: message ?? 'PIN code not found',
      );
    }

    final postOfficeList = data['PostOffice'] as List<dynamic>? ?? [];
    final postOffices = postOfficeList
        .map((po) => PostOffice.fromJson(po as Map<String, dynamic>))
        .toList();

    return PinCodeResponse(
      status: status,
      postOffices: postOffices,
      message: message,
    );
  }

  /// Check if response is successful
  bool get isSuccess => status == 'Success' && postOffices.isNotEmpty;

  /// Get the first post office (usually the main one)
  PostOffice? get firstPostOffice =>
      postOffices.isNotEmpty ? postOffices.first : null;
}

/// Post office details from PIN code API
class PostOffice {
  final String name;
  final String? description;
  final String? branchType;
  final String? deliveryStatus;
  final String circle;
  final String district;
  final String division;
  final String region;
  final String block;
  final String state;
  final String country;
  final String pincode;

  PostOffice({
    required this.name,
    this.description,
    this.branchType,
    this.deliveryStatus,
    required this.circle,
    required this.district,
    required this.division,
    required this.region,
    required this.block,
    required this.state,
    required this.country,
    required this.pincode,
  });

  /// Parse from JSON
  factory PostOffice.fromJson(Map<String, dynamic> json) {
    return PostOffice(
      name: json['Name'] as String? ?? '',
      description: json['Description'] as String?,
      branchType: json['BranchType'] as String?,
      deliveryStatus: json['DeliveryStatus'] as String?,
      circle: json['Circle'] as String? ?? '',
      district: json['District'] as String? ?? '',
      division: json['Division'] as String? ?? '',
      region: json['Region'] as String? ?? '',
      block: json['Block'] as String? ?? '',
      state: json['State'] as String? ?? '',
      country: json['Country'] as String? ?? 'India',
      pincode: json['Pincode'] as String? ?? '',
    );
  }

  /// Convert to map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'district': district,
      'block': block,
      'state': state,
      'pincode': pincode,
    };
  }

  @override
  String toString() {
    return 'PostOffice(name: $name, district: $district, state: $state)';
  }
}

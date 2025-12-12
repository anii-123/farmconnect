import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pincode_response.dart';
import '../utils/constants.dart';

/// Service for fetching location details from PIN code
class PinCodeService {
  static final PinCodeService instance = PinCodeService._init();
  PinCodeService._init();

  /// Fetch location details by PIN code
  /// Returns PinCodeResponse with location data or error
  Future<PinCodeResponse> fetchLocationByPinCode(String pinCode) async {
    try {
      // Validate PIN code format
      if (pinCode.length != 6 || !RegExp(r'^\d{6}$').hasMatch(pinCode)) {
        return PinCodeResponse(
          status: 'Error',
          postOffices: [],
          message: 'Invalid PIN code format',
        );
      }

      // Build API URL
      final url = Uri.parse('${AppConstants.pinCodeApiBase}/$pinCode');

      // Make API request with timeout
      final response = await http.get(url).timeout(
        Duration(seconds: AppConstants.apiTimeoutSeconds),
        onTimeout: () {
          throw Exception('Request timeout');
        },
      );

      // Check response status
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as List<dynamic>;
        return PinCodeResponse.fromJson(jsonData);
      } else {
        return PinCodeResponse(
          status: 'Error',
          postOffices: [],
          message: 'Failed to fetch data. Status: ${response.statusCode}',
        );
      }
    } catch (e) {
      return PinCodeResponse(
        status: 'Error',
        postOffices: [],
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Get location details with better error handling
  Future<Map<String, dynamic>> getLocationDetails(String pinCode) async {
    try {
      final response = await fetchLocationByPinCode(pinCode);

      if (response.isSuccess && response.firstPostOffice != null) {
        final postOffice = response.firstPostOffice!;
        
        return {
          'success': true,
          'state': postOffice.state,
          'district': postOffice.district,
          'taluka': postOffice.block,
          'villages': response.postOffices.map((po) => po.name).toList(),
          'message': 'Location found successfully',
        };
      } else {
        return {
          'success': false,
          'state': '',
          'district': '',
          'taluka': '',
          'villages': <String>[],
          'message': response.message ?? AppConstants.errorPinCodeNotFound,
        };
      }
    } catch (e) {
      return {
        'success': false,
        'state': '',
        'district': '',
        'taluka': '',
        'villages': <String>[],
        'message': 'Error: ${e.toString()}',
      };
    }
  }

  /// Check if PIN code is valid (makes actual API call)
  Future<bool> isValidPinCode(String pinCode) async {
    final response = await fetchLocationByPinCode(pinCode);
    return response.isSuccess;
  }
}

import 'dart:math';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:geolocator/geolocator.dart';
import '../utils/constants.dart';

/// Service for handling location and distance calculations
class LocationService {
  static final LocationService instance = LocationService._init();
  LocationService._init();

  /// Check if we're running on web
  bool get isWeb => kIsWeb;

  /// Check if location permission is granted
  Future<bool> checkLocationPermission() async {
    if (isWeb) {
      // On web, we'll check when we try to get location
      return true;
    }
    
    LocationPermission permission = await Geolocator.checkPermission();
    return permission == LocationPermission.always || 
           permission == LocationPermission.whileInUse;
  }

  /// Request location permission
  Future<bool> requestLocationPermission() async {
    if (isWeb) {
      // On web, permission is requested automatically when getting location
      return true;
    }
    
    LocationPermission permission = await Geolocator.requestPermission();
    return permission == LocationPermission.always || 
           permission == LocationPermission.whileInUse;
  }

  /// Check if location services are enabled
  Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  /// Get current position
  Future<Position?> getCurrentPosition() async {
    try {
      // Check if location service is enabled
      final serviceEnabled = await isLocationServiceEnabled();
      if (!serviceEnabled && !isWeb) {
        throw Exception(AppConstants.errorLocationDisabled);
      }

      // Check permission
      final hasPermission = await checkLocationPermission();
      if (!hasPermission) {
        final granted = await requestLocationPermission();
        if (!granted && !isWeb) {
          throw Exception(AppConstants.errorLocationPermission);
        }
      }

      // Get position with timeout
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      ).timeout(
        Duration(seconds: AppConstants.locationTimeoutSeconds),
        onTimeout: () {
          throw Exception('Location timeout');
        },
      );

      return position;
    } catch (e) {
      print('Error getting location: $e');
      // On web, if location fails, return a default position near Nagpur
      if (isWeb) {
        // Return approximate Nagpur location for demo purposes
        return Position(
          latitude: 21.1458,
          longitude: 79.0882,
          timestamp: DateTime.now(),
          accuracy: 0,
          altitude: 0,
          altitudeAccuracy: 0,
          heading: 0,
          headingAccuracy: 0,
          speed: 0,
          speedAccuracy: 0,
        );
      }
      return null;
    }
  }

  /// Calculate distance between two coordinates using Haversine formula
  /// Returns distance in kilometers
  double calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadius = 6371.0; // Earth's radius in kilometers

    // Convert degrees to radians
    final dLat = _degreesToRadians(lat2 - lat1);
    final dLon = _degreesToRadians(lon2 - lon1);

    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_degreesToRadians(lat1)) *
            cos(_degreesToRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    final distance = earthRadius * c;

    return distance;
  }

  /// Convert degrees to radians
  double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }

  /// Calculate distance from current location to APMC market
  /// Returns distance in kilometers, or null if location unavailable
  Future<double?> getDistanceFromApmc() async {
    try {
      final position = await getCurrentPosition();
      
      if (position == null) {
        return null;
      }

      final distance = calculateDistance(
        position.latitude,
        position.longitude,
        AppConstants.apmcLatitude,
        AppConstants.apmcLongitude,
      );

      return distance;
    } catch (e) {
      print('Error calculating distance: $e');
      return null;
    }
  }

  /// Calculate distance from specific coordinates to APMC market
  double getDistanceFromApmcByCoordinates(double latitude, double longitude) {
    return calculateDistance(
      latitude,
      longitude,
      AppConstants.apmcLatitude,
      AppConstants.apmcLongitude,
    );
  }

  /// Format distance for display
  String formatDistance(double distanceInKm) {
    if (distanceInKm < 1) {
      return '${(distanceInKm * 1000).toStringAsFixed(0)} m';
    } else if (distanceInKm < 10) {
      return '${distanceInKm.toStringAsFixed(2)} km';
    } else {
      return '${distanceInKm.toStringAsFixed(1)} km';
    }
  }

  /// Open location settings
  Future<void> openLocationSettings() async {
    await Geolocator.openLocationSettings();
  }

  /// Open app settings
  Future<void> openAppSettings() async {
    await openAppSettings();
  }
}

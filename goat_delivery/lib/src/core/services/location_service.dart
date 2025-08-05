import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

import '../utils/app_logger.dart';

/// Professional Location Service for GOAT DELIVERY
/// 
/// Handles:
/// - Location permissions
/// - Real-time location tracking
/// - Background location updates
/// - Location accuracy settings
/// - Battery optimization
class LocationService {
  static LocationService? _instance;
  static LocationService get instance => _instance ??= LocationService._();
  LocationService._();

  Position? _currentPosition;
  bool _isTracking = false;
  Stream<Position>? _positionStream;

  /// Get current location with proper error handling
  Future<Position?> getCurrentLocation() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        AppLogger.error('Location services are disabled', 'Services disabled');
        return null;
      }

      // Check location permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          AppLogger.error('Location permissions are denied', 'Permissions denied');
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        AppLogger.error('Location permissions are permanently denied', 'Permissions permanently denied');
        return null;
      }

      // Get current position with high accuracy
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      _currentPosition = position;
      AppLogger.userAction('location_obtained', {
        'latitude': position.latitude,
        'longitude': position.longitude,
        'accuracy': position.accuracy,
      });

      return position;
    } catch (e) {
      AppLogger.error('Failed to get current location', e.toString());
      return null;
    }
  }

  /// Start real-time location tracking for delivery
  Stream<Position>? startLocationTracking() {
    if (_isTracking) return _positionStream;

    try {
      const LocationSettings locationSettings = LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // Update every 10 meters
      );

      _positionStream = Geolocator.getPositionStream(
        locationSettings: locationSettings,
      );

      _isTracking = true;
      AppLogger.userAction('location_tracking_started');

      return _positionStream;
    } catch (e) {
      AppLogger.error('Failed to start location tracking', e.toString());
      return null;
    }
  }

  /// Stop location tracking to save battery
  void stopLocationTracking() {
    if (_isTracking) {
      _isTracking = false;
      _positionStream = null;
      AppLogger.userAction('location_tracking_stopped');
    }
  }

  /// Check if location permissions are granted
  Future<bool> hasLocationPermission() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      return permission == LocationPermission.always ||
             permission == LocationPermission.whileInUse;
    } catch (e) {
      AppLogger.error('Failed to check location permission', e.toString());
      return false;
    }
  }

  /// Request location permissions with proper handling
  Future<bool> requestLocationPermission() async {
    try {
      // First check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return false;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        // Open app settings for user to manually enable
        await Geolocator.openAppSettings();
        return false;
      }

      bool granted = permission == LocationPermission.always ||
                    permission == LocationPermission.whileInUse;

      if (granted) {
        AppLogger.userAction('location_permission_granted');
      } else {
        AppLogger.userAction('location_permission_denied');
      }

      return granted;
    } catch (e) {
      AppLogger.error('Failed to request location permission', e.toString());
      return false;
    }
  }

  /// Calculate distance between two points
  double calculateDistance(
    double startLatitude,
    double startLongitude,
    double endLatitude,
    double endLongitude,
  ) {
    return Geolocator.distanceBetween(
      startLatitude,
      startLongitude,
      endLatitude,
      endLongitude,
    );
  }

  /// Get formatted address from coordinates (requires geocoding service)
  Future<String> getAddressFromCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      // This would typically use a geocoding service
      // For now, return coordinates as string
      return '${latitude.toStringAsFixed(4)}, ${longitude.toStringAsFixed(4)}';
    } catch (e) {
      AppLogger.error('Failed to get address from coordinates', e.toString());
      return 'Unknown location';
    }
  }

  /// Show location permission dialog
  static Future<bool> showLocationPermissionDialog(BuildContext context) async {
    return await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.location_on, color: Colors.red),
            SizedBox(width: 8),
            Text('Location Access Required'),
          ],
        ),
        content: const Text(
          'GOAT DELIVERY needs location access to:\n\n'
          '• Find nearby orders\n'
          '• Navigate to pickup and delivery locations\n'
          '• Track delivery progress\n'
          '• Provide accurate ETAs to customers\n\n'
          'Your location is only used during active deliveries.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Not Now'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Enable Location'),
          ),
        ],
      ),
    ) ?? false;
  }

  /// Show location settings dialog
  static Future<bool> showLocationSettingsDialog(BuildContext context) async {
    return await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.settings_outlined, color: Colors.orange),
            SizedBox(width: 8),
            Text('Location Services Disabled'),
          ],
        ),
        content: const Text(
          'Location services are turned off. Please enable location services in your device settings to use GOAT DELIVERY.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await Geolocator.openLocationSettings();
              Navigator.of(context).pop(true);
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    ) ?? false;
  }

  /// Get current position (cached if available)
  Position? get currentPosition => _currentPosition;

  /// Check if currently tracking location
  bool get isTracking => _isTracking;

  /// Get location accuracy status
  Future<String> getLocationAccuracyStatus() async {
    try {
      Position? position = await getCurrentLocation();
      if (position == null) return 'Location unavailable';

      if (position.accuracy <= 5) {
        return 'Excellent (${position.accuracy.toStringAsFixed(1)}m)';
      } else if (position.accuracy <= 10) {
        return 'Good (${position.accuracy.toStringAsFixed(1)}m)';
      } else if (position.accuracy <= 20) {
        return 'Fair (${position.accuracy.toStringAsFixed(1)}m)';
      } else {
        return 'Poor (${position.accuracy.toStringAsFixed(1)}m)';
      }
    } catch (e) {
      return 'Error getting accuracy';
    }
  }

  /// Dispose resources
  void dispose() {
    stopLocationTracking();
    _currentPosition = null;
  }
}

import 'dart:math';
import 'package:geolocator/geolocator.dart';

/// Intelligent Pricing Service for GOAT Delivery
/// 
/// Features:
/// - Distance-based pricing
/// - Dynamic pricing based on demand
/// - Time-based multipliers
/// - Special area pricing
/// - Minimum fare guarantee
class PricingService {
  // Base pricing configuration
  static const double _baseFare = 25.0; // Base fare in rupees
  static const double _perKmRate = 8.0; // Rate per kilometer
  static const double _minimumFare = 35.0; // Minimum fare
  static const double _maximumFare = 500.0; // Maximum fare cap
  
  // Time-based multipliers
  static const double _peakHourMultiplier = 1.3; // 30% extra during peak hours
  static const double _nightMultiplier = 1.2; // 20% extra during night (10 PM - 6 AM)
  static const double _weekendMultiplier = 1.1; // 10% extra on weekends
  
  // Special area multipliers
  static const Map<String, double> _areaMultipliers = {
    'airport': 1.5,
    'mall': 1.2,
    'hospital': 1.1,
    'tech_park': 1.3,
    'residential': 1.0,
  };

  /// Calculate delivery price based on multiple factors
  static Future<PricingResult> calculatePrice({
    required double pickupLat,
    required double pickupLng,
    required double deliveryLat,
    required double deliveryLng,
    required double orderValue,
    String? specialArea,
    DateTime? orderTime,
  }) async {
    try {
      // Calculate distance
      final distance = Geolocator.distanceBetween(
        pickupLat,
        pickupLng,
        deliveryLat,
        deliveryLng,
      ) / 1000; // Convert to kilometers
      
      // Base calculation
      double price = _baseFare + (distance * _perKmRate);
      
      // Apply time-based multipliers
      final now = orderTime ?? DateTime.now();
      price *= _getTimeMultiplier(now);
      
      // Apply area multiplier
      if (specialArea != null && _areaMultipliers.containsKey(specialArea)) {
        price *= _areaMultipliers[specialArea]!;
      }
      
      // Apply order value based discount/premium
      price *= _getOrderValueMultiplier(orderValue);
      
      // Apply minimum and maximum fare limits
      price = price.clamp(_minimumFare, _maximumFare);
      
      // Calculate driver earnings (80% of total fare)
      final driverEarnings = price * 0.8;
      final platformFee = price * 0.2;
      
      return PricingResult(
        totalFare: price,
        driverEarnings: driverEarnings,
        platformFee: platformFee,
        distance: distance,
        baseFare: _baseFare,
        distanceFare: distance * _perKmRate,
        timeMultiplier: _getTimeMultiplier(now),
        areaMultiplier: _areaMultipliers[specialArea] ?? 1.0,
        orderValueMultiplier: _getOrderValueMultiplier(orderValue),
        breakdown: _generateBreakdown(
          distance,
          _getTimeMultiplier(now),
          _areaMultipliers[specialArea] ?? 1.0,
          _getOrderValueMultiplier(orderValue),
          orderValue,
        ),
      );
    } catch (e) {
      // Fallback to minimum fare if calculation fails
      return PricingResult(
        totalFare: _minimumFare,
        driverEarnings: _minimumFare * 0.8,
        platformFee: _minimumFare * 0.2,
        distance: 0,
        baseFare: _baseFare,
        distanceFare: 0,
        timeMultiplier: 1.0,
        areaMultiplier: 1.0,
        orderValueMultiplier: 1.0,
        breakdown: ['Error in calculation - using minimum fare'],
      );
    }
  }

  /// Get time-based multiplier
  static double _getTimeMultiplier(DateTime time) {
    double multiplier = 1.0;
    
    // Peak hours: 8-10 AM, 6-9 PM
    final hour = time.hour;
    if ((hour >= 8 && hour <= 10) || (hour >= 18 && hour <= 21)) {
      multiplier *= _peakHourMultiplier;
    }
    
    // Night hours: 10 PM - 6 AM
    if (hour >= 22 || hour <= 6) {
      multiplier *= _nightMultiplier;
    }
    
    // Weekend: Saturday and Sunday
    if (time.weekday == DateTime.saturday || time.weekday == DateTime.sunday) {
      multiplier *= _weekendMultiplier;
    }
    
    return multiplier;
  }

  /// Get order value based multiplier
  static double _getOrderValueMultiplier(double orderValue) {
    if (orderValue >= 1000) {
      return 0.9; // 10% discount for high-value orders
    } else if (orderValue >= 500) {
      return 0.95; // 5% discount for medium-value orders
    } else if (orderValue < 200) {
      return 1.1; // 10% premium for low-value orders
    }
    return 1.0; // No change for regular orders
  }

  /// Generate detailed pricing breakdown
  static List<String> _generateBreakdown(
    double distance,
    double timeMultiplier,
    double areaMultiplier,
    double orderValueMultiplier,
    double orderValue,
  ) {
    final breakdown = <String>[];
    
    breakdown.add('Base fare: ₹${_baseFare.toStringAsFixed(2)}');
    breakdown.add('Distance (${distance.toStringAsFixed(1)} km): ₹${(distance * _perKmRate).toStringAsFixed(2)}');
    
    if (timeMultiplier > 1.0) {
      final percentage = ((timeMultiplier - 1.0) * 100).round();
      breakdown.add('Time surcharge (+$percentage%): Applied');
    }
    
    if (areaMultiplier > 1.0) {
      final percentage = ((areaMultiplier - 1.0) * 100).round();
      breakdown.add('Area surcharge (+$percentage%): Applied');
    }
    
    if (orderValueMultiplier < 1.0) {
      final percentage = ((1.0 - orderValueMultiplier) * 100).round();
      breakdown.add('High-value discount (-$percentage%): Applied');
    } else if (orderValueMultiplier > 1.0) {
      final percentage = ((orderValueMultiplier - 1.0) * 100).round();
      breakdown.add('Low-value surcharge (+$percentage%): Applied');
    }
    
    return breakdown;
  }

  /// Estimate delivery time based on distance and traffic
  static int estimateDeliveryTime(double distance, {bool isPeakHour = false}) {
    // Base speed: 25 km/h in normal traffic, 15 km/h in peak traffic
    final speed = isPeakHour ? 15.0 : 25.0;
    final travelTime = (distance / speed * 60).round(); // Convert to minutes
    
    // Add pickup and delivery time (5 minutes each)
    final totalTime = travelTime + 10;
    
    // Minimum 15 minutes, maximum 90 minutes
    return totalTime.clamp(15, 90);
  }

  /// Get surge pricing multiplier based on demand
  static double getSurgeMultiplier({
    required int activeOrders,
    required int availableDrivers,
    required DateTime time,
  }) {
    if (availableDrivers == 0) return 2.0; // Maximum surge when no drivers
    
    final demandRatio = activeOrders / availableDrivers;
    
    if (demandRatio >= 3.0) {
      return 2.0; // 100% surge
    } else if (demandRatio >= 2.0) {
      return 1.5; // 50% surge
    } else if (demandRatio >= 1.5) {
      return 1.3; // 30% surge
    } else if (demandRatio >= 1.2) {
      return 1.2; // 20% surge
    }
    
    return 1.0; // No surge
  }
}

/// Result of pricing calculation
class PricingResult {
  final double totalFare;
  final double driverEarnings;
  final double platformFee;
  final double distance;
  final double baseFare;
  final double distanceFare;
  final double timeMultiplier;
  final double areaMultiplier;
  final double orderValueMultiplier;
  final List<String> breakdown;

  const PricingResult({
    required this.totalFare,
    required this.driverEarnings,
    required this.platformFee,
    required this.distance,
    required this.baseFare,
    required this.distanceFare,
    required this.timeMultiplier,
    required this.areaMultiplier,
    required this.orderValueMultiplier,
    required this.breakdown,
  });

  /// Get formatted total fare
  String get formattedTotalFare => '₹${totalFare.toStringAsFixed(0)}';
  
  /// Get formatted driver earnings
  String get formattedDriverEarnings => '₹${driverEarnings.toStringAsFixed(0)}';
  
  /// Get formatted platform fee
  String get formattedPlatformFee => '₹${platformFee.toStringAsFixed(0)}';
  
  /// Get formatted distance
  String get formattedDistance => '${distance.toStringAsFixed(1)} km';
  
  /// Check if surge pricing is applied
  bool get hasSurge => timeMultiplier > 1.0 || areaMultiplier > 1.0;
  
  /// Get surge percentage
  int get surgePercentage {
    final totalMultiplier = timeMultiplier * areaMultiplier;
    return ((totalMultiplier - 1.0) * 100).round();
  }
}

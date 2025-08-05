import 'package:freezed_annotation/freezed_annotation.dart';

part 'delivery.freezed.dart';
part 'delivery.g.dart';

/// Delivery entity for GOAT DELIVERY drivers
/// 
/// Represents delivery assignments with GPS tracking and route optimization
@freezed
class Delivery with _$Delivery {
  const factory Delivery({
    required String id,
    required String orderId,
    required String driverId,
    required String customerId,
    required DeliveryStatus status,
    required DeliveryAddress pickupAddress,
    required DeliveryAddress deliveryAddress,
    required DateTime assignedAt,
    
    // Timing
    DateTime? estimatedPickupTime,
    DateTime? actualPickupTime,
    DateTime? estimatedDeliveryTime,
    DateTime? actualDeliveryTime,
    
    // Route & Navigation
    List<RoutePoint>? route,
    double? totalDistance,
    int? estimatedDuration, // in minutes
    String? navigationInstructions,
    
    // Current Location
    LocationPoint? currentLocation,
    DateTime? lastLocationUpdate,
    
    // Delivery Details
    required List<DeliveryItem> items,
    double? totalWeight,
    String? specialInstructions,
    String? deliveryNotes,
    
    // Payment
    required PaymentMethod paymentMethod,
    double? cashToCollect,
    bool? paymentCollected,
    
    // Photos & Proof
    List<String>? pickupPhotos,
    List<String>? deliveryPhotos,
    String? customerSignature,
    String? deliveryProofNote,
    
    // Communication
    List<DeliveryMessage>? messages,
    DateTime? lastCustomerContact,
    
    // Ratings & Feedback
    double? customerRating,
    String? customerFeedback,
    double? driverSelfRating,
    String? driverNotes,
    
    // Issues & Support
    List<DeliveryIssue>? issues,
    bool? needsSupport,
    String? supportNotes,
    
    // Earnings
    double? deliveryFee,
    double? driverEarnings,
    double? tips,
    
    // Metadata
    DateTime? updatedAt,
    Map<String, dynamic>? metadata,
  }) = _Delivery;

  factory Delivery.fromJson(Map<String, dynamic> json) => _$DeliveryFromJson(json);
}

/// Delivery item details
@freezed
class DeliveryItem with _$DeliveryItem {
  const factory DeliveryItem({
    required String productId,
    required String productName,
    required double quantity,
    required String unit,
    
    String? productImage,
    String? description,
    String? specialHandling,
    bool? isTemperatureSensitive,
    bool? isFragile,
    bool? requiresRefrigeration,
    
    // Status
    DeliveryItemStatus? status,
    String? statusNote,
  }) = _DeliveryItem;

  factory DeliveryItem.fromJson(Map<String, dynamic> json) => _$DeliveryItemFromJson(json);
}

/// Location point for GPS tracking
@freezed
class LocationPoint with _$LocationPoint {
  const factory LocationPoint({
    required double latitude,
    required double longitude,
    required DateTime timestamp,
    
    double? accuracy,
    double? altitude,
    double? speed,
    double? heading,
    String? address,
  }) = _LocationPoint;

  factory LocationPoint.fromJson(Map<String, dynamic> json) => _$LocationPointFromJson(json);
}

/// Route point for navigation
@freezed
class RoutePoint with _$RoutePoint {
  const factory RoutePoint({
    required double latitude,
    required double longitude,
    required int sequence,
    
    String? instruction,
    double? distanceToNext,
    int? timeToNext, // in seconds
    String? streetName,
    String? landmark,
  }) = _RoutePoint;

  factory RoutePoint.fromJson(Map<String, dynamic> json) => _$RoutePointFromJson(json);
}

/// Delivery address (reused from order)
@freezed
class DeliveryAddress with _$DeliveryAddress {
  const factory DeliveryAddress({
    required String fullAddress,
    required String city,
    required String state,
    required String zipCode,
    required double latitude,
    required double longitude,
    
    String? landmark,
    String? contactPerson,
    String? contactPhone,
    String? accessInstructions,
  }) = _DeliveryAddress;

  factory DeliveryAddress.fromJson(Map<String, dynamic> json) => _$DeliveryAddressFromJson(json);
}

/// Delivery message for communication
@freezed
class DeliveryMessage with _$DeliveryMessage {
  const factory DeliveryMessage({
    required String id,
    required String senderId,
    required String senderType, // driver, customer, support
    required String message,
    required DateTime timestamp,
    
    String? messageType, // text, image, location
    String? imageUrl,
    LocationPoint? location,
    bool? isRead,
  }) = _DeliveryMessage;

  factory DeliveryMessage.fromJson(Map<String, dynamic> json) => _$DeliveryMessageFromJson(json);
}

/// Delivery issue tracking
@freezed
class DeliveryIssue with _$DeliveryIssue {
  const factory DeliveryIssue({
    required String id,
    required DeliveryIssueType type,
    required String description,
    required DateTime reportedAt,
    required IssueStatus status,
    
    String? reportedBy,
    String? resolution,
    DateTime? resolvedAt,
    String? resolvedBy,
    List<String>? attachments,
  }) = _DeliveryIssue;

  factory DeliveryIssue.fromJson(Map<String, dynamic> json) => _$DeliveryIssueFromJson(json);
}

/// Delivery status enumeration
@JsonEnum()
enum DeliveryStatus {
  @JsonValue('assigned')
  assigned,
  
  @JsonValue('accepted')
  accepted,
  
  @JsonValue('en_route_to_pickup')
  enRouteToPickup,
  
  @JsonValue('arrived_at_pickup')
  arrivedAtPickup,
  
  @JsonValue('picked_up')
  pickedUp,
  
  @JsonValue('en_route_to_delivery')
  enRouteToDelivery,
  
  @JsonValue('arrived_at_delivery')
  arrivedAtDelivery,
  
  @JsonValue('delivered')
  delivered,
  
  @JsonValue('failed')
  failed,
  
  @JsonValue('cancelled')
  cancelled,
  
  @JsonValue('returned')
  returned,
}

/// Delivery item status
@JsonEnum()
enum DeliveryItemStatus {
  @JsonValue('pending')
  pending,
  
  @JsonValue('picked_up')
  pickedUp,
  
  @JsonValue('in_transit')
  inTransit,
  
  @JsonValue('delivered')
  delivered,
  
  @JsonValue('damaged')
  damaged,
  
  @JsonValue('missing')
  missing,
  
  @JsonValue('refused')
  refused,
}

/// Payment method (reused from order)
@JsonEnum()
enum PaymentMethod {
  @JsonValue('cash_on_delivery')
  cashOnDelivery,
  
  @JsonValue('prepaid')
  prepaid,
  
  @JsonValue('card_on_delivery')
  cardOnDelivery,
}

/// Delivery issue types
@JsonEnum()
enum DeliveryIssueType {
  @JsonValue('customer_not_available')
  customerNotAvailable,
  
  @JsonValue('wrong_address')
  wrongAddress,
  
  @JsonValue('product_damaged')
  productDamaged,
  
  @JsonValue('product_missing')
  productMissing,
  
  @JsonValue('payment_issue')
  paymentIssue,
  
  @JsonValue('vehicle_breakdown')
  vehicleBreakdown,
  
  @JsonValue('traffic_delay')
  trafficDelay,
  
  @JsonValue('weather_issue')
  weatherIssue,
  
  @JsonValue('customer_complaint')
  customerComplaint,
  
  @JsonValue('other')
  other,
}

/// Issue status
@JsonEnum()
enum IssueStatus {
  @JsonValue('open')
  open,
  
  @JsonValue('in_progress')
  inProgress,
  
  @JsonValue('resolved')
  resolved,
  
  @JsonValue('closed')
  closed,
}

/// Extensions for Delivery entity
extension DeliveryExtensions on Delivery {
  /// Check if delivery is active
  bool get isActive => ![
    DeliveryStatus.delivered,
    DeliveryStatus.failed,
    DeliveryStatus.cancelled,
    DeliveryStatus.returned,
  ].contains(status);
  
  /// Check if driver is en route
  bool get isEnRoute => [
    DeliveryStatus.enRouteToPickup,
    DeliveryStatus.enRouteToDelivery,
  ].contains(status);
  
  /// Check if delivery is completed
  bool get isCompleted => status == DeliveryStatus.delivered;
  
  /// Get total delivery time
  Duration? get totalDeliveryTime {
    if (actualDeliveryTime == null) return null;
    return actualDeliveryTime!.difference(assignedAt);
  }
  
  /// Get pickup time
  Duration? get pickupTime {
    if (actualPickupTime == null) return null;
    return actualPickupTime!.difference(assignedAt);
  }
  
  /// Get transit time
  Duration? get transitTime {
    if (actualPickupTime == null || actualDeliveryTime == null) return null;
    return actualDeliveryTime!.difference(actualPickupTime!);
  }
  
  /// Get formatted distance
  String get formattedDistance {
    if (totalDistance == null) return 'Unknown';
    if (totalDistance! < 1) {
      return '${(totalDistance! * 1000).toInt()} m';
    }
    return '${totalDistance!.toStringAsFixed(1)} km';
  }
  
  /// Get formatted duration
  String get formattedDuration {
    if (estimatedDuration == null) return 'Unknown';
    final hours = estimatedDuration! ~/ 60;
    final minutes = estimatedDuration! % 60;
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${minutes}m';
  }
  
  /// Get total earnings
  double get totalEarnings {
    return (driverEarnings ?? 0) + (tips ?? 0);
  }
  
  /// Get formatted earnings
  String get formattedEarnings => '₹${totalEarnings.toStringAsFixed(2)}';
  
  /// Check if payment needs to be collected
  bool get needsPaymentCollection {
    return paymentMethod == PaymentMethod.cashOnDelivery && 
           !(paymentCollected ?? false);
  }
  
  /// Get unresolved issues count
  int get unresolvedIssuesCount {
    if (issues == null) return 0;
    return issues!.where((issue) => 
      issue.status != IssueStatus.resolved && 
      issue.status != IssueStatus.closed
    ).length;
  }
  
  /// Check if delivery has issues
  bool get hasIssues => unresolvedIssuesCount > 0;
  
  /// Get delivery address as single line
  String get deliveryAddressLine {
    return '${deliveryAddress.fullAddress}, ${deliveryAddress.city}';
  }
  
  /// Get pickup address as single line
  String get pickupAddressLine {
    return '${pickupAddress.fullAddress}, ${pickupAddress.city}';
  }
}

/// Delivery status extensions
extension DeliveryStatusExtensions on DeliveryStatus {
  /// Get display name
  String get displayName {
    switch (this) {
      case DeliveryStatus.assigned:
        return 'Assigned';
      case DeliveryStatus.accepted:
        return 'Accepted';
      case DeliveryStatus.enRouteToPickup:
        return 'En Route to Pickup';
      case DeliveryStatus.arrivedAtPickup:
        return 'Arrived at Pickup';
      case DeliveryStatus.pickedUp:
        return 'Picked Up';
      case DeliveryStatus.enRouteToDelivery:
        return 'En Route to Delivery';
      case DeliveryStatus.arrivedAtDelivery:
        return 'Arrived at Delivery';
      case DeliveryStatus.delivered:
        return 'Delivered';
      case DeliveryStatus.failed:
        return 'Failed';
      case DeliveryStatus.cancelled:
        return 'Cancelled';
      case DeliveryStatus.returned:
        return 'Returned';
    }
  }
  
  /// Get status color
  String get colorHex {
    switch (this) {
      case DeliveryStatus.assigned:
        return '#FF9800'; // Orange
      case DeliveryStatus.accepted:
        return '#2196F3'; // Blue
      case DeliveryStatus.enRouteToPickup:
        return '#9C27B0'; // Purple
      case DeliveryStatus.arrivedAtPickup:
        return '#FF5722'; // Deep Orange
      case DeliveryStatus.pickedUp:
        return '#3F51B5'; // Indigo
      case DeliveryStatus.enRouteToDelivery:
        return '#00BCD4'; // Cyan
      case DeliveryStatus.arrivedAtDelivery:
        return '#4CAF50'; // Green
      case DeliveryStatus.delivered:
        return '#4CAF50'; // Green
      case DeliveryStatus.failed:
        return '#F44336'; // Red
      case DeliveryStatus.cancelled:
        return '#795548'; // Brown
      case DeliveryStatus.returned:
        return '#607D8B'; // Blue Grey
    }
  }
  
  /// Get status icon
  String get icon {
    switch (this) {
      case DeliveryStatus.assigned:
        return '📋';
      case DeliveryStatus.accepted:
        return '✅';
      case DeliveryStatus.enRouteToPickup:
        return '🚗';
      case DeliveryStatus.arrivedAtPickup:
        return '📍';
      case DeliveryStatus.pickedUp:
        return '📦';
      case DeliveryStatus.enRouteToDelivery:
        return '🚚';
      case DeliveryStatus.arrivedAtDelivery:
        return '🏠';
      case DeliveryStatus.delivered:
        return '🎉';
      case DeliveryStatus.failed:
        return '❌';
      case DeliveryStatus.cancelled:
        return '🚫';
      case DeliveryStatus.returned:
        return '↩️';
    }
  }
}

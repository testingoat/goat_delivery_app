import 'package:freezed_annotation/freezed_annotation.dart';

part 'order.freezed.dart';
part 'order.g.dart';

/// Order entity for GOAT DELIVERY
/// 
/// Represents customer orders with delivery tracking and payment info
@freezed
class Order with _$Order {
  const factory Order({
    required String id,
    required String customerId,
    required String customerName,
    required String customerPhone,
    required OrderStatus status,
    required List<OrderItem> items,
    required DeliveryAddress deliveryAddress,
    required PaymentInfo paymentInfo,
    required double subtotal,
    required double deliveryFee,
    required double tax,
    required double total,
    required String currency,
    required DateTime createdAt,
    
    // Driver Assignment
    String? driverId,
    String? driverName,
    String? driverPhone,
    DateTime? driverAssignedAt,
    
    // Delivery Tracking
    DateTime? estimatedDeliveryTime,
    DateTime? actualDeliveryTime,
    List<OrderStatusUpdate>? statusUpdates,
    DeliveryLocation? currentLocation,
    
    // Special Instructions
    String? specialInstructions,
    String? deliveryNotes,
    
    // Ratings & Feedback
    double? customerRating,
    String? customerFeedback,
    double? driverRating,
    String? driverFeedback,
    
    // Metadata
    DateTime? updatedAt,
    String? orderSource, // app, web, phone
    Map<String, dynamic>? metadata,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}

/// Order item representing products in an order
@freezed
class OrderItem with _$OrderItem {
  const factory OrderItem({
    required String productId,
    required String productName,
    required String productImage,
    required double unitPrice,
    required double quantity,
    required String unit,
    required double totalPrice,
    
    // Product details at time of order
    String? productDescription,
    String? sellerId,
    String? sellerName,
    String? breed,
    String? cutType,
    
    // Special requests
    String? specialRequests,
    String? processingInstructions,
    
    // Status
    OrderItemStatus? status,
    String? statusNote,
  }) = _OrderItem;

  factory OrderItem.fromJson(Map<String, dynamic> json) => _$OrderItemFromJson(json);
}

/// Delivery address information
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
    String? buildingName,
    String? floorNumber,
    String? apartmentNumber,
    String? contactPerson,
    String? contactPhone,
    String? deliveryInstructions,
  }) = _DeliveryAddress;

  factory DeliveryAddress.fromJson(Map<String, dynamic> json) => _$DeliveryAddressFromJson(json);
}

/// Payment information
@freezed
class PaymentInfo with _$PaymentInfo {
  const factory PaymentInfo({
    required PaymentMethod method,
    required PaymentStatus status,
    required double amount,
    required String currency,
    
    String? transactionId,
    String? paymentGateway,
    DateTime? paidAt,
    String? failureReason,
    
    // Card details (masked)
    String? cardLast4,
    String? cardBrand,
    
    // UPI details
    String? upiId,
    
    // Bank transfer details
    String? bankName,
    String? accountNumber,
  }) = _PaymentInfo;

  factory PaymentInfo.fromJson(Map<String, dynamic> json) => _$PaymentInfoFromJson(json);
}

/// Order status update for tracking
@freezed
class OrderStatusUpdate with _$OrderStatusUpdate {
  const factory OrderStatusUpdate({
    required OrderStatus status,
    required DateTime timestamp,
    required String message,
    
    String? location,
    String? updatedBy,
    String? notes,
    double? latitude,
    double? longitude,
  }) = _OrderStatusUpdate;

  factory OrderStatusUpdate.fromJson(Map<String, dynamic> json) => _$OrderStatusUpdateFromJson(json);
}

/// Current delivery location
@freezed
class DeliveryLocation with _$DeliveryLocation {
  const factory DeliveryLocation({
    required double latitude,
    required double longitude,
    required DateTime timestamp,
    
    String? address,
    double? accuracy,
    double? speed,
    double? heading,
  }) = _DeliveryLocation;

  factory DeliveryLocation.fromJson(Map<String, dynamic> json) => _$DeliveryLocationFromJson(json);
}

/// Order status enumeration
@JsonEnum()
enum OrderStatus {
  @JsonValue('pending')
  pending,
  
  @JsonValue('confirmed')
  confirmed,
  
  @JsonValue('preparing')
  preparing,
  
  @JsonValue('ready_for_pickup')
  readyForPickup,
  
  @JsonValue('picked_up')
  pickedUp,
  
  @JsonValue('in_transit')
  inTransit,
  
  @JsonValue('delivered')
  delivered,
  
  @JsonValue('cancelled')
  cancelled,
  
  @JsonValue('refunded')
  refunded,
}

/// Order item status
@JsonEnum()
enum OrderItemStatus {
  @JsonValue('pending')
  pending,
  
  @JsonValue('confirmed')
  confirmed,
  
  @JsonValue('preparing')
  preparing,
  
  @JsonValue('ready')
  ready,
  
  @JsonValue('unavailable')
  unavailable,
  
  @JsonValue('substituted')
  substituted,
}

/// Payment method enumeration
@JsonEnum()
enum PaymentMethod {
  @JsonValue('cash_on_delivery')
  cashOnDelivery,
  
  @JsonValue('credit_card')
  creditCard,
  
  @JsonValue('debit_card')
  debitCard,
  
  @JsonValue('upi')
  upi,
  
  @JsonValue('net_banking')
  netBanking,
  
  @JsonValue('wallet')
  wallet,
  
  @JsonValue('bank_transfer')
  bankTransfer,
}

/// Payment status enumeration
@JsonEnum()
enum PaymentStatus {
  @JsonValue('pending')
  pending,
  
  @JsonValue('processing')
  processing,
  
  @JsonValue('completed')
  completed,
  
  @JsonValue('failed')
  failed,
  
  @JsonValue('refunded')
  refunded,
  
  @JsonValue('partially_refunded')
  partiallyRefunded,
}

/// Extensions for Order entity
extension OrderExtensions on Order {
  /// Get formatted total amount
  String get formattedTotal => '$currency ${total.toStringAsFixed(2)}';
  
  /// Get formatted subtotal
  String get formattedSubtotal => '$currency ${subtotal.toStringAsFixed(2)}';
  
  /// Get formatted delivery fee
  String get formattedDeliveryFee => '$currency ${deliveryFee.toStringAsFixed(2)}';
  
  /// Get total items count
  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity.toInt());
  
  /// Check if order is active (not completed/cancelled)
  bool get isActive => ![
    OrderStatus.delivered,
    OrderStatus.cancelled,
    OrderStatus.refunded,
  ].contains(status);
  
  /// Check if order can be cancelled
  bool get canBeCancelled => [
    OrderStatus.pending,
    OrderStatus.confirmed,
    OrderStatus.preparing,
  ].contains(status);
  
  /// Check if order is being delivered
  bool get isInDelivery => [
    OrderStatus.pickedUp,
    OrderStatus.inTransit,
  ].contains(status);
  
  /// Get estimated delivery time remaining
  Duration? get estimatedTimeRemaining {
    if (estimatedDeliveryTime == null) return null;
    final now = DateTime.now();
    if (estimatedDeliveryTime!.isBefore(now)) return null;
    return estimatedDeliveryTime!.difference(now);
  }
  
  /// Get order age
  Duration get orderAge => DateTime.now().difference(createdAt);
  
  /// Get delivery duration (if delivered)
  Duration? get deliveryDuration {
    if (actualDeliveryTime == null) return null;
    return actualDeliveryTime!.difference(createdAt);
  }
  
  /// Check if payment is completed
  bool get isPaymentCompleted => paymentInfo.status == PaymentStatus.completed;
  
  /// Check if cash on delivery
  bool get isCashOnDelivery => paymentInfo.method == PaymentMethod.cashOnDelivery;
  
  /// Get latest status update
  OrderStatusUpdate? get latestStatusUpdate {
    if (statusUpdates == null || statusUpdates!.isEmpty) return null;
    return statusUpdates!.last;
  }
  
  /// Get delivery address as single line
  String get deliveryAddressLine {
    return '${deliveryAddress.fullAddress}, ${deliveryAddress.city}, ${deliveryAddress.state} ${deliveryAddress.zipCode}';
  }
}

/// Order status extensions
extension OrderStatusExtensions on OrderStatus {
  /// Get display name
  String get displayName {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.readyForPickup:
        return 'Ready for Pickup';
      case OrderStatus.pickedUp:
        return 'Picked Up';
      case OrderStatus.inTransit:
        return 'In Transit';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
      case OrderStatus.refunded:
        return 'Refunded';
    }
  }
  
  /// Get status color
  String get colorHex {
    switch (this) {
      case OrderStatus.pending:
        return '#FF9800'; // Orange
      case OrderStatus.confirmed:
        return '#2196F3'; // Blue
      case OrderStatus.preparing:
        return '#9C27B0'; // Purple
      case OrderStatus.readyForPickup:
        return '#FF5722'; // Deep Orange
      case OrderStatus.pickedUp:
        return '#3F51B5'; // Indigo
      case OrderStatus.inTransit:
        return '#00BCD4'; // Cyan
      case OrderStatus.delivered:
        return '#4CAF50'; // Green
      case OrderStatus.cancelled:
        return '#F44336'; // Red
      case OrderStatus.refunded:
        return '#795548'; // Brown
    }
  }
  
  /// Get status icon
  String get icon {
    switch (this) {
      case OrderStatus.pending:
        return '⏳';
      case OrderStatus.confirmed:
        return '✅';
      case OrderStatus.preparing:
        return '👨‍🍳';
      case OrderStatus.readyForPickup:
        return '📦';
      case OrderStatus.pickedUp:
        return '🚚';
      case OrderStatus.inTransit:
        return '🛣️';
      case OrderStatus.delivered:
        return '🎉';
      case OrderStatus.cancelled:
        return '❌';
      case OrderStatus.refunded:
        return '💰';
    }
  }
  
  /// Check if status is final (no more updates expected)
  bool get isFinal => [
    OrderStatus.delivered,
    OrderStatus.cancelled,
    OrderStatus.refunded,
  ].contains(this);
}

/// Payment method extensions
extension PaymentMethodExtensions on PaymentMethod {
  /// Get display name
  String get displayName {
    switch (this) {
      case PaymentMethod.cashOnDelivery:
        return 'Cash on Delivery';
      case PaymentMethod.creditCard:
        return 'Credit Card';
      case PaymentMethod.debitCard:
        return 'Debit Card';
      case PaymentMethod.upi:
        return 'UPI';
      case PaymentMethod.netBanking:
        return 'Net Banking';
      case PaymentMethod.wallet:
        return 'Wallet';
      case PaymentMethod.bankTransfer:
        return 'Bank Transfer';
    }
  }
  
  /// Get payment icon
  String get icon {
    switch (this) {
      case PaymentMethod.cashOnDelivery:
        return '💵';
      case PaymentMethod.creditCard:
        return '💳';
      case PaymentMethod.debitCard:
        return '💳';
      case PaymentMethod.upi:
        return '📱';
      case PaymentMethod.netBanking:
        return '🏦';
      case PaymentMethod.wallet:
        return '👛';
      case PaymentMethod.bankTransfer:
        return '🏧';
    }
  }
}

import 'dart:async';

import '../../orders/domain/entities/order.dart';
import '../../delivery/domain/entities/delivery.dart';

/// Order ingestion repository interface for GOAT DELIVERY
/// 
/// Handles real-time order ingestion from the marketplace server
/// via WebSocket connections and REST API endpoints
abstract class OrderIngestionRepository {
  /// WebSocket connection stream for real-time order updates
  Stream<OrderIngestionEvent> get orderStream;
  
  /// Connection status stream
  Stream<ConnectionStatus> get connectionStatusStream;
  
  /// Current connection status
  ConnectionStatus get currentConnectionStatus;
  
  // Connection Management
  
  /// Initialize connection to marketplace server
  Future<bool> initialize({
    required String serverUrl,
    required String apiKey,
    String? driverId,
    Map<String, String>? headers,
  });
  
  /// Connect to WebSocket for real-time updates
  Future<bool> connect();
  
  /// Disconnect from WebSocket
  Future<void> disconnect();
  
  /// Reconnect with exponential backoff
  Future<bool> reconnect();
  
  /// Check connection health
  Future<bool> ping();
  
  // Order Ingestion
  
  /// Fetch pending orders from REST API
  Future<List<Order>> fetchPendingOrders({
    String? driverId,
    String? location,
    int? limit,
    int? offset,
  });
  
  /// Fetch order details by ID
  Future<Order?> fetchOrderById(String orderId);
  
  /// Subscribe to order updates for specific driver
  Future<bool> subscribeToDriverOrders(String driverId);
  
  /// Unsubscribe from order updates
  Future<bool> unsubscribeFromDriverOrders(String driverId);
  
  /// Subscribe to orders in specific area
  Future<bool> subscribeToAreaOrders({
    required double latitude,
    required double longitude,
    required double radiusKm,
  });
  
  /// Unsubscribe from area orders
  Future<bool> unsubscribeFromAreaOrders();
  
  // Order Actions
  
  /// Accept an order (driver side)
  Future<OrderActionResult> acceptOrder({
    required String orderId,
    required String driverId,
    DateTime? estimatedPickupTime,
    DateTime? estimatedDeliveryTime,
  });
  
  /// Reject an order (driver side)
  Future<OrderActionResult> rejectOrder({
    required String orderId,
    required String driverId,
    String? reason,
  });
  
  /// Update order status
  Future<OrderActionResult> updateOrderStatus({
    required String orderId,
    required OrderStatus status,
    String? notes,
    double? latitude,
    double? longitude,
  });
  
  /// Update delivery location
  Future<bool> updateDeliveryLocation({
    required String orderId,
    required double latitude,
    required double longitude,
    double? accuracy,
    double? speed,
    double? heading,
  });
  
  /// Complete order delivery
  Future<OrderActionResult> completeDelivery({
    required String orderId,
    List<String>? deliveryPhotos,
    String? customerSignature,
    String? deliveryNotes,
    double? customerRating,
  });
  
  /// Report delivery issue
  Future<bool> reportDeliveryIssue({
    required String orderId,
    required String issueType,
    required String description,
    List<String>? attachments,
  });
  
  // Driver Management
  
  /// Update driver availability
  Future<bool> updateDriverAvailability({
    required String driverId,
    required bool isAvailable,
  });
  
  /// Update driver location
  Future<bool> updateDriverLocation({
    required String driverId,
    required double latitude,
    required double longitude,
    double? accuracy,
    double? speed,
    double? heading,
  });
  
  /// Get driver statistics
  Future<DriverStats?> getDriverStats(String driverId);
  
  // Batch Operations
  
  /// Sync offline orders when connection is restored
  Future<List<OrderSyncResult>> syncOfflineOrders();
  
  /// Batch update multiple order statuses
  Future<List<OrderActionResult>> batchUpdateOrderStatus(
    List<OrderStatusUpdate> updates,
  );
  
  // Configuration
  
  /// Update ingestion settings
  Future<bool> updateSettings(OrderIngestionSettings settings);
  
  /// Get current settings
  OrderIngestionSettings get currentSettings;
  
  // Cleanup
  
  /// Dispose resources and close connections
  Future<void> dispose();
}

/// Order ingestion event types
abstract class OrderIngestionEvent {
  DateTime get timestamp;
  String get eventType;
  Map<String, dynamic> get data;
}

/// New order available event
class NewOrderEvent extends OrderIngestionEvent {
  final Order order;
  @override
  final DateTime timestamp;
  
  NewOrderEvent({
    required this.order,
    required this.timestamp,
  });
  
  @override
  String get eventType => 'new_order';
  
  @override
  Map<String, dynamic> get data => {
    'order': order.toJson(),
  };
}

/// Order status update event
class OrderStatusUpdateEvent extends OrderIngestionEvent {
  final String orderId;
  final OrderStatus oldStatus;
  final OrderStatus newStatus;
  final String? notes;
  @override
  final DateTime timestamp;
  
  OrderStatusUpdateEvent({
    required this.orderId,
    required this.oldStatus,
    required this.newStatus,
    this.notes,
    required this.timestamp,
  });
  
  @override
  String get eventType => 'order_status_update';
  
  @override
  Map<String, dynamic> get data => {
    'order_id': orderId,
    'old_status': oldStatus.name,
    'new_status': newStatus.name,
    'notes': notes,
  };
}

/// Order cancelled event
class OrderCancelledEvent extends OrderIngestionEvent {
  final String orderId;
  final String reason;
  @override
  final DateTime timestamp;
  
  OrderCancelledEvent({
    required this.orderId,
    required this.reason,
    required this.timestamp,
  });
  
  @override
  String get eventType => 'order_cancelled';
  
  @override
  Map<String, dynamic> get data => {
    'order_id': orderId,
    'reason': reason,
  };
}

/// Driver assignment event
class DriverAssignmentEvent extends OrderIngestionEvent {
  final String orderId;
  final String driverId;
  final String driverName;
  @override
  final DateTime timestamp;
  
  DriverAssignmentEvent({
    required this.orderId,
    required this.driverId,
    required this.driverName,
    required this.timestamp,
  });
  
  @override
  String get eventType => 'driver_assignment';
  
  @override
  Map<String, dynamic> get data => {
    'order_id': orderId,
    'driver_id': driverId,
    'driver_name': driverName,
  };
}

/// Connection status enumeration
enum ConnectionStatus {
  disconnected,
  connecting,
  connected,
  reconnecting,
  error,
}

/// Order action result
class OrderActionResult {
  final bool success;
  final String? message;
  final String? errorCode;
  final Order? updatedOrder;
  final Map<String, dynamic>? data;
  
  const OrderActionResult({
    required this.success,
    this.message,
    this.errorCode,
    this.updatedOrder,
    this.data,
  });
  
  factory OrderActionResult.success({
    String? message,
    Order? updatedOrder,
    Map<String, dynamic>? data,
  }) {
    return OrderActionResult(
      success: true,
      message: message,
      updatedOrder: updatedOrder,
      data: data,
    );
  }
  
  factory OrderActionResult.error({
    required String message,
    String? errorCode,
    Map<String, dynamic>? data,
  }) {
    return OrderActionResult(
      success: false,
      message: message,
      errorCode: errorCode,
      data: data,
    );
  }
}

/// Order sync result for offline operations
class OrderSyncResult {
  final String orderId;
  final bool success;
  final String? error;
  final DateTime syncedAt;
  
  const OrderSyncResult({
    required this.orderId,
    required this.success,
    this.error,
    required this.syncedAt,
  });
}

/// Driver statistics
class DriverStats {
  final String driverId;
  final int totalDeliveries;
  final int completedDeliveries;
  final int cancelledDeliveries;
  final double averageRating;
  final double totalEarnings;
  final Duration averageDeliveryTime;
  final DateTime lastActiveAt;
  
  const DriverStats({
    required this.driverId,
    required this.totalDeliveries,
    required this.completedDeliveries,
    required this.cancelledDeliveries,
    required this.averageRating,
    required this.totalEarnings,
    required this.averageDeliveryTime,
    required this.lastActiveAt,
  });
  
  double get completionRate {
    if (totalDeliveries == 0) return 0.0;
    return completedDeliveries / totalDeliveries;
  }
  
  double get cancellationRate {
    if (totalDeliveries == 0) return 0.0;
    return cancelledDeliveries / totalDeliveries;
  }
}

/// Order ingestion settings
class OrderIngestionSettings {
  final String serverUrl;
  final String apiKey;
  final Duration reconnectInterval;
  final int maxReconnectAttempts;
  final Duration heartbeatInterval;
  final bool enableOfflineMode;
  final int maxOfflineOrders;
  final bool autoAcceptOrders;
  final double maxDeliveryRadius;
  
  const OrderIngestionSettings({
    required this.serverUrl,
    required this.apiKey,
    this.reconnectInterval = const Duration(seconds: 5),
    this.maxReconnectAttempts = 10,
    this.heartbeatInterval = const Duration(seconds: 30),
    this.enableOfflineMode = true,
    this.maxOfflineOrders = 100,
    this.autoAcceptOrders = false,
    this.maxDeliveryRadius = 10.0, // km
  });
}

/// Order status update for batch operations
class OrderStatusUpdate {
  final String orderId;
  final OrderStatus status;
  final String? notes;
  final double? latitude;
  final double? longitude;
  final DateTime timestamp;
  
  const OrderStatusUpdate({
    required this.orderId,
    required this.status,
    this.notes,
    this.latitude,
    this.longitude,
    required this.timestamp,
  });
}

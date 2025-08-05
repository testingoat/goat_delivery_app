import 'dart:io';

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/utils/app_logger.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../delivery/domain/entities/delivery.dart';
import '../../domain/repositories/order_ingestion_repository.dart' as ingestion;

part 'order_api_service.g.dart';

/// REST API service for order ingestion
/// 
/// Handles HTTP requests to the GOAT marketplace server
/// for order management and driver operations
@RestApi()
abstract class OrderApiService {
  factory OrderApiService(Dio dio, {String baseUrl}) = _OrderApiService;
  
  // Order Management
  
  /// Fetch pending orders for driver
  @GET('/api/v1/orders/pending')
  Future<ApiResponse<List<Order>>> getPendingOrders({
    @Query('driver_id') String? driverId,
    @Query('latitude') double? latitude,
    @Query('longitude') double? longitude,
    @Query('radius_km') double? radiusKm,
    @Query('limit') int? limit,
    @Query('offset') int? offset,
  });
  
  /// Fetch order details by ID
  @GET('/api/v1/orders/{orderId}')
  Future<ApiResponse<Order>> getOrderById(
    @Path('orderId') String orderId,
  );
  
  /// Accept an order
  @POST('/api/v1/orders/{orderId}/accept')
  Future<ApiResponse<Order>> acceptOrder(
    @Path('orderId') String orderId,
    @Body() AcceptOrderRequest request,
  );
  
  /// Reject an order
  @POST('/api/v1/orders/{orderId}/reject')
  Future<ApiResponse<Map<String, dynamic>>> rejectOrder(
    @Path('orderId') String orderId,
    @Body() RejectOrderRequest request,
  );
  
  /// Update order status
  @PUT('/api/v1/orders/{orderId}/status')
  Future<ApiResponse<Order>> updateOrderStatus(
    @Path('orderId') String orderId,
    @Body() UpdateOrderStatusRequest request,
  );
  
  /// Complete order delivery
  @POST('/api/v1/orders/{orderId}/complete')
  Future<ApiResponse<Order>> completeDelivery(
    @Path('orderId') String orderId,
    @Body() CompleteDeliveryRequest request,
  );
  
  // Driver Management
  
  /// Update driver availability
  @PUT('/api/v1/drivers/{driverId}/availability')
  Future<ApiResponse<Map<String, dynamic>>> updateDriverAvailability(
    @Path('driverId') String driverId,
    @Body() UpdateAvailabilityRequest request,
  );

  /// Update driver location
  @PUT('/api/v1/drivers/{driverId}/location')
  Future<ApiResponse<Map<String, dynamic>>> updateDriverLocation(
    @Path('driverId') String driverId,
    @Body() UpdateLocationRequest request,
  );
  
  /// Get driver statistics
  @GET('/api/v1/drivers/{driverId}/stats')
  Future<ApiResponse<ingestion.DriverStats>> getDriverStats(
    @Path('driverId') String driverId,
  );
  
  // Delivery Tracking
  
  /// Update delivery location
  @PUT('/api/v1/deliveries/{orderId}/location')
  Future<ApiResponse<Map<String, dynamic>>> updateDeliveryLocation(
    @Path('orderId') String orderId,
    @Body() UpdateLocationRequest request,
  );

  /// Report delivery issue
  @POST('/api/v1/deliveries/{orderId}/issues')
  Future<ApiResponse<Map<String, dynamic>>> reportDeliveryIssue(
    @Path('orderId') String orderId,
    @Body() ReportIssueRequest request,
  );
  
  /// Upload delivery photos
  @POST('/api/v1/deliveries/{orderId}/photos')
  @MultiPart()
  Future<ApiResponse<List<String>>> uploadDeliveryPhotos(
    @Path('orderId') String orderId,
    @Part() List<MultipartFile> photos,
  );
  
  // Batch Operations
  
  /// Sync offline orders
  @POST('/api/v1/orders/sync')
  Future<ApiResponse<List<ingestion.OrderSyncResult>>> syncOfflineOrders(
    @Body() SyncOfflineOrdersRequest request,
  );

  /// Batch update order statuses
  @PUT('/api/v1/orders/batch-status')
  Future<ApiResponse<List<ingestion.OrderActionResult>>> batchUpdateOrderStatus(
    @Body() BatchUpdateStatusRequest request,
  );
}

/// API response wrapper
class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? message;
  final String? errorCode;
  final Map<String, dynamic>? metadata;
  
  const ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.errorCode,
    this.metadata,
  });
  
  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) {
    return ApiResponse<T>(
      success: json['success'] as bool? ?? false,
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      message: json['message'] as String?,
      errorCode: json['error_code'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }
}

/// Request models

class AcceptOrderRequest {
  final String driverId;
  final DateTime? estimatedPickupTime;
  final DateTime? estimatedDeliveryTime;
  final String? notes;
  
  const AcceptOrderRequest({
    required this.driverId,
    this.estimatedPickupTime,
    this.estimatedDeliveryTime,
    this.notes,
  });
  
  Map<String, dynamic> toJson() => {
    'driver_id': driverId,
    'estimated_pickup_time': estimatedPickupTime?.toIso8601String(),
    'estimated_delivery_time': estimatedDeliveryTime?.toIso8601String(),
    'notes': notes,
  };
}

class RejectOrderRequest {
  final String driverId;
  final String reason;
  final String? notes;
  
  const RejectOrderRequest({
    required this.driverId,
    required this.reason,
    this.notes,
  });
  
  Map<String, dynamic> toJson() => {
    'driver_id': driverId,
    'reason': reason,
    'notes': notes,
  };
}

class UpdateOrderStatusRequest {
  final OrderStatus status;
  final String? notes;
  final double? latitude;
  final double? longitude;
  final DateTime timestamp;
  
  const UpdateOrderStatusRequest({
    required this.status,
    this.notes,
    this.latitude,
    this.longitude,
    required this.timestamp,
  });
  
  Map<String, dynamic> toJson() => {
    'status': status.name,
    'notes': notes,
    'latitude': latitude,
    'longitude': longitude,
    'timestamp': timestamp.toIso8601String(),
  };
}

class CompleteDeliveryRequest {
  final List<String>? deliveryPhotos;
  final String? customerSignature;
  final String? deliveryNotes;
  final double? customerRating;
  final bool paymentCollected;
  final DateTime completedAt;
  
  const CompleteDeliveryRequest({
    this.deliveryPhotos,
    this.customerSignature,
    this.deliveryNotes,
    this.customerRating,
    required this.paymentCollected,
    required this.completedAt,
  });
  
  Map<String, dynamic> toJson() => {
    'delivery_photos': deliveryPhotos,
    'customer_signature': customerSignature,
    'delivery_notes': deliveryNotes,
    'customer_rating': customerRating,
    'payment_collected': paymentCollected,
    'completed_at': completedAt.toIso8601String(),
  };
}

class UpdateAvailabilityRequest {
  final bool isAvailable;
  final DateTime timestamp;
  
  const UpdateAvailabilityRequest({
    required this.isAvailable,
    required this.timestamp,
  });
  
  Map<String, dynamic> toJson() => {
    'is_available': isAvailable,
    'timestamp': timestamp.toIso8601String(),
  };
}

class UpdateLocationRequest {
  final double latitude;
  final double longitude;
  final double? accuracy;
  final double? speed;
  final double? heading;
  final DateTime timestamp;
  
  const UpdateLocationRequest({
    required this.latitude,
    required this.longitude,
    this.accuracy,
    this.speed,
    this.heading,
    required this.timestamp,
  });
  
  Map<String, dynamic> toJson() => {
    'latitude': latitude,
    'longitude': longitude,
    'accuracy': accuracy,
    'speed': speed,
    'heading': heading,
    'timestamp': timestamp.toIso8601String(),
  };
}

class ReportIssueRequest {
  final String issueType;
  final String description;
  final List<String>? attachments;
  final DateTime reportedAt;
  
  const ReportIssueRequest({
    required this.issueType,
    required this.description,
    this.attachments,
    required this.reportedAt,
  });
  
  Map<String, dynamic> toJson() => {
    'issue_type': issueType,
    'description': description,
    'attachments': attachments,
    'reported_at': reportedAt.toIso8601String(),
  };
}

class SyncOfflineOrdersRequest {
  final List<OfflineOrderAction> actions;
  final String driverId;
  final DateTime syncedAt;
  
  const SyncOfflineOrdersRequest({
    required this.actions,
    required this.driverId,
    required this.syncedAt,
  });
  
  Map<String, dynamic> toJson() => {
    'actions': actions.map((a) => a.toJson()).toList(),
    'driver_id': driverId,
    'synced_at': syncedAt.toIso8601String(),
  };
}

class OfflineOrderAction {
  final String orderId;
  final String action;
  final Map<String, dynamic> data;
  final DateTime timestamp;
  
  const OfflineOrderAction({
    required this.orderId,
    required this.action,
    required this.data,
    required this.timestamp,
  });
  
  Map<String, dynamic> toJson() => {
    'order_id': orderId,
    'action': action,
    'data': data,
    'timestamp': timestamp.toIso8601String(),
  };
}

class BatchUpdateStatusRequest {
  final List<ingestion.OrderStatusUpdate> updates;
  final String driverId;

  const BatchUpdateStatusRequest({
    required this.updates,
    required this.driverId,
  });

  Map<String, dynamic> toJson() => {
    'updates': updates.map((u) => {
      'order_id': u.orderId,
      'status': u.status.name,
      'notes': u.notes,
      'latitude': u.latitude,
      'longitude': u.longitude,
      'timestamp': u.timestamp.toIso8601String(),
    }).toList(),
    'driver_id': driverId,
  };
}

/// HTTP client factory for order API
class OrderApiClient {
  static Dio createDio({
    required String baseUrl,
    required String apiKey,
    Duration? connectTimeout,
    Duration? receiveTimeout,
    Duration? sendTimeout,
  }) {
    final dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: connectTimeout ?? const Duration(seconds: 30),
      receiveTimeout: receiveTimeout ?? const Duration(seconds: 30),
      sendTimeout: sendTimeout ?? const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $apiKey',
        'User-Agent': 'GOAT-Delivery-App/1.0.0',
      },
    ));
    
    // Add interceptors
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      logPrint: (object) => AppLogger.debug('HTTP', {'message': object.toString()}),
    ));
    
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        AppLogger.info('HTTP Request', {
          'method': options.method,
          'url': options.uri.toString(),
          'headers': options.headers,
        });
        handler.next(options);
      },
      onResponse: (response, handler) {
        AppLogger.info('HTTP Response', {
          'status_code': response.statusCode,
          'url': response.requestOptions.uri.toString(),
        });
        handler.next(response);
      },
      onError: (error, handler) {
        AppLogger.error('HTTP Error', {
          'status_code': error.response?.statusCode,
          'url': error.requestOptions.uri.toString(),
          'message': error.message,
        });
        handler.next(error);
      },
    ));
    
    return dio;
  }
  
  static OrderApiService create({
    required String baseUrl,
    required String apiKey,
    Duration? connectTimeout,
    Duration? receiveTimeout,
    Duration? sendTimeout,
  }) {
    final dio = createDio(
      baseUrl: baseUrl,
      apiKey: apiKey,
      connectTimeout: connectTimeout,
      receiveTimeout: receiveTimeout,
      sendTimeout: sendTimeout,
    );
    
    return OrderApiService(dio, baseUrl: baseUrl);
  }
}

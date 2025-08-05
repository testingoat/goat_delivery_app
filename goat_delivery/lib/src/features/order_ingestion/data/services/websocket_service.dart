import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as status;

import '../../../../core/utils/app_logger.dart';
import '../../domain/repositories/order_ingestion_repository.dart';

/// WebSocket service for real-time order ingestion
/// 
/// Handles WebSocket connections to the GOAT marketplace server
/// with automatic reconnection and error handling
class WebSocketService {
  WebSocketChannel? _channel;
  StreamSubscription? _subscription;
  Timer? _heartbeatTimer;
  Timer? _reconnectTimer;
  
  final StreamController<OrderIngestionEvent> _eventController = 
      StreamController<OrderIngestionEvent>.broadcast();
  
  final StreamController<ConnectionStatus> _statusController = 
      StreamController<ConnectionStatus>.broadcast();
  
  ConnectionStatus _currentStatus = ConnectionStatus.disconnected;
  int _reconnectAttempts = 0;
  
  // Configuration
  String? _serverUrl;
  String? _apiKey;
  String? _driverId;
  Map<String, String>? _headers;
  Duration _reconnectInterval = const Duration(seconds: 5);
  int _maxReconnectAttempts = 10;
  Duration _heartbeatInterval = const Duration(seconds: 30);
  
  /// Stream of order ingestion events
  Stream<OrderIngestionEvent> get eventStream => _eventController.stream;
  
  /// Stream of connection status updates
  Stream<ConnectionStatus> get statusStream => _statusController.stream;
  
  /// Current connection status
  ConnectionStatus get currentStatus => _currentStatus;
  
  /// Check if WebSocket is connected
  bool get isConnected => _currentStatus == ConnectionStatus.connected;
  
  /// Initialize WebSocket service
  Future<bool> initialize({
    required String serverUrl,
    required String apiKey,
    String? driverId,
    Map<String, String>? headers,
    Duration? reconnectInterval,
    int? maxReconnectAttempts,
    Duration? heartbeatInterval,
  }) async {
    try {
      _serverUrl = serverUrl;
      _apiKey = apiKey;
      _driverId = driverId;
      _headers = headers ?? {};
      
      if (reconnectInterval != null) _reconnectInterval = reconnectInterval;
      if (maxReconnectAttempts != null) _maxReconnectAttempts = maxReconnectAttempts;
      if (heartbeatInterval != null) _heartbeatInterval = heartbeatInterval;
      
      // Add authentication headers
      _headers!['Authorization'] = 'Bearer $_apiKey';
      if (_driverId != null) {
        _headers!['X-Driver-ID'] = _driverId!;
      }
      
      AppLogger.info('WebSocket service initialized', {
        'server_url': _serverUrl,
        'driver_id': _driverId,
      });
      
      return true;
    } catch (e) {
      AppLogger.error('Failed to initialize WebSocket service', error: e);
      return false;
    }
  }
  
  /// Connect to WebSocket server
  Future<bool> connect() async {
    if (_serverUrl == null || _apiKey == null) {
      AppLogger.error('WebSocket service not initialized');
      return false;
    }
    
    if (isConnected) {
      AppLogger.info('WebSocket already connected');
      return true;
    }
    
    try {
      _updateStatus(ConnectionStatus.connecting);
      
      // Convert HTTP URL to WebSocket URL
      final wsUrl = _serverUrl!
          .replaceFirst('http://', 'ws://')
          .replaceFirst('https://', 'wss://');
      
      final uri = Uri.parse('$wsUrl/ws/orders');
      
      AppLogger.info('Connecting to WebSocket', {'url': uri.toString()});
      
      _channel = WebSocketChannel.connect(
        uri,
        protocols: ['goat-delivery-v1'],
      );
      
      // Wait for connection to be established
      await _channel!.ready;
      
      // Send authentication message
      await _sendAuthMessage();
      
      // Start listening to messages
      _startListening();
      
      // Start heartbeat
      _startHeartbeat();
      
      _updateStatus(ConnectionStatus.connected);
      _reconnectAttempts = 0;
      
      AppLogger.info('WebSocket connected successfully');
      return true;
      
    } catch (e) {
      AppLogger.error('Failed to connect to WebSocket', error: e);
      _updateStatus(ConnectionStatus.error);
      
      // Schedule reconnection
      _scheduleReconnect();
      return false;
    }
  }
  
  /// Disconnect from WebSocket server
  Future<void> disconnect() async {
    try {
      _stopHeartbeat();
      _stopReconnectTimer();
      
      await _subscription?.cancel();
      _subscription = null;
      
      await _channel?.sink.close(status.goingAway);
      _channel = null;
      
      _updateStatus(ConnectionStatus.disconnected);
      
      AppLogger.info('WebSocket disconnected');
    } catch (e) {
      AppLogger.error('Error during WebSocket disconnect', error: e);
    }
  }
  
  /// Reconnect to WebSocket server
  Future<bool> reconnect() async {
    if (_reconnectAttempts >= _maxReconnectAttempts) {
      AppLogger.error('Max reconnect attempts reached');
      _updateStatus(ConnectionStatus.error);
      return false;
    }
    
    _reconnectAttempts++;
    _updateStatus(ConnectionStatus.reconnecting);
    
    AppLogger.info('Attempting to reconnect', {
      'attempt': _reconnectAttempts,
      'max_attempts': _maxReconnectAttempts,
    });
    
    await disconnect();
    
    // Wait before reconnecting
    await Future.delayed(_reconnectInterval);
    
    return await connect();
  }
  
  /// Send ping to check connection health
  Future<bool> ping() async {
    if (!isConnected) return false;
    
    try {
      await _sendMessage({
        'type': 'ping',
        'timestamp': DateTime.now().toIso8601String(),
      });
      return true;
    } catch (e) {
      AppLogger.error('Failed to send ping', error: e);
      return false;
    }
  }
  
  /// Subscribe to driver orders
  Future<bool> subscribeToDriverOrders(String driverId) async {
    if (!isConnected) return false;
    
    try {
      await _sendMessage({
        'type': 'subscribe',
        'channel': 'driver_orders',
        'driver_id': driverId,
      });
      
      AppLogger.info('Subscribed to driver orders', {'driver_id': driverId});
      return true;
    } catch (e) {
      AppLogger.error('Failed to subscribe to driver orders', error: e);
      return false;
    }
  }
  
  /// Subscribe to area orders
  Future<bool> subscribeToAreaOrders({
    required double latitude,
    required double longitude,
    required double radiusKm,
  }) async {
    if (!isConnected) return false;
    
    try {
      await _sendMessage({
        'type': 'subscribe',
        'channel': 'area_orders',
        'location': {
          'latitude': latitude,
          'longitude': longitude,
          'radius_km': radiusKm,
        },
      });
      
      AppLogger.info('Subscribed to area orders', {
        'latitude': latitude,
        'longitude': longitude,
        'radius_km': radiusKm,
      });
      return true;
    } catch (e) {
      AppLogger.error('Failed to subscribe to area orders', error: e);
      return false;
    }
  }
  
  /// Send order action (accept/reject/update)
  Future<bool> sendOrderAction({
    required String action,
    required String orderId,
    Map<String, dynamic>? data,
  }) async {
    if (!isConnected) return false;
    
    try {
      await _sendMessage({
        'type': 'order_action',
        'action': action,
        'order_id': orderId,
        'driver_id': _driverId,
        'timestamp': DateTime.now().toIso8601String(),
        ...?data,
      });
      
      AppLogger.info('Sent order action', {
        'action': action,
        'order_id': orderId,
      });
      return true;
    } catch (e) {
      AppLogger.error('Failed to send order action', error: e);
      return false;
    }
  }
  
  /// Send location update
  Future<bool> sendLocationUpdate({
    required double latitude,
    required double longitude,
    double? accuracy,
    double? speed,
    double? heading,
  }) async {
    if (!isConnected) return false;
    
    try {
      await _sendMessage({
        'type': 'location_update',
        'driver_id': _driverId,
        'location': {
          'latitude': latitude,
          'longitude': longitude,
          'accuracy': accuracy,
          'speed': speed,
          'heading': heading,
          'timestamp': DateTime.now().toIso8601String(),
        },
      });
      
      return true;
    } catch (e) {
      AppLogger.error('Failed to send location update', error: e);
      return false;
    }
  }
  
  /// Dispose resources
  Future<void> dispose() async {
    await disconnect();
    await _eventController.close();
    await _statusController.close();
  }
  
  // Private methods
  
  void _updateStatus(ConnectionStatus status) {
    if (_currentStatus != status) {
      _currentStatus = status;
      _statusController.add(status);
      
      AppLogger.info('WebSocket status changed', {
        'status': status.name,
      });
    }
  }
  
  Future<void> _sendAuthMessage() async {
    await _sendMessage({
      'type': 'auth',
      'api_key': _apiKey,
      'driver_id': _driverId,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }
  
  Future<void> _sendMessage(Map<String, dynamic> message) async {
    if (_channel == null) throw Exception('WebSocket not connected');
    
    final jsonMessage = jsonEncode(message);
    _channel!.sink.add(jsonMessage);
    
    AppLogger.debug('Sent WebSocket message', {'message': message});
  }
  
  void _startListening() {
    _subscription = _channel!.stream.listen(
      _handleMessage,
      onError: _handleError,
      onDone: _handleDisconnection,
    );
  }
  
  void _handleMessage(dynamic message) {
    try {
      final data = jsonDecode(message as String) as Map<String, dynamic>;
      final event = _parseEvent(data);
      
      if (event != null) {
        _eventController.add(event);
        AppLogger.debug('Received WebSocket event', {
          'type': event.eventType,
          'data': event.data,
        });
      }
    } catch (e) {
      AppLogger.error('Failed to parse WebSocket message', error: e);
    }
  }
  
  void _handleError(dynamic error) {
    AppLogger.error('WebSocket error', error: error);
    _updateStatus(ConnectionStatus.error);
    _scheduleReconnect();
  }
  
  void _handleDisconnection() {
    AppLogger.info('WebSocket disconnected');
    _updateStatus(ConnectionStatus.disconnected);
    _scheduleReconnect();
  }
  
  OrderIngestionEvent? _parseEvent(Map<String, dynamic> data) {
    final type = data['type'] as String?;
    final timestamp = DateTime.tryParse(data['timestamp'] as String? ?? '') ?? 
                     DateTime.now();
    
    switch (type) {
      case 'new_order':
        // Parse new order event
        // Implementation depends on Order.fromJson
        break;
      case 'order_status_update':
        // Parse order status update event
        break;
      case 'order_cancelled':
        // Parse order cancelled event
        break;
      case 'driver_assignment':
        // Parse driver assignment event
        break;
      case 'pong':
        // Handle pong response
        return null;
      default:
        AppLogger.warning('Unknown event type', {'type': type});
        return null;
    }
    
    return null; // Placeholder - implement based on actual event types
  }
  
  void _startHeartbeat() {
    _heartbeatTimer = Timer.periodic(_heartbeatInterval, (timer) {
      if (isConnected) {
        ping();
      }
    });
  }
  
  void _stopHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
  }
  
  void _scheduleReconnect() {
    if (_reconnectAttempts < _maxReconnectAttempts) {
      _stopReconnectTimer();
      _reconnectTimer = Timer(_reconnectInterval, () {
        reconnect();
      });
    }
  }
  
  void _stopReconnectTimer() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
  }
}

import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

/// GOAT DELIVERY App Logger
/// 
/// Centralized logging utility with different log levels:
/// - Debug: Development debugging information
/// - Info: General information messages
/// - Warning: Warning messages for potential issues
/// - Error: Error messages with stack traces
/// - Fatal: Critical errors that may crash the app
class AppLogger {
  AppLogger._();

  static const String _appName = 'GOAT_DELIVERY';
  
  // ANSI color codes for console output
  static const String _reset = '\x1B[0m';
  static const String _red = '\x1B[31m';
  static const String _green = '\x1B[32m';
  static const String _yellow = '\x1B[33m';
  static const String _blue = '\x1B[34m';
  static const String _magenta = '\x1B[35m';
  static const String _cyan = '\x1B[36m';
  static const String _white = '\x1B[37m';
  static const String _bold = '\x1B[1m';

  /// Log debug messages (only in debug mode)
  static void debug(String message, [Object? data]) {
    if (kDebugMode) {
      _log(
        level: 'DEBUG',
        message: message,
        data: data,
        color: _cyan,
      );
    }
  }

  /// Log info messages
  static void info(String message, [Object? data]) {
    _log(
      level: 'INFO',
      message: message,
      data: data,
      color: _green,
    );
  }

  /// Log warning messages
  static void warning(String message, [Object? data]) {
    _log(
      level: 'WARNING',
      message: message,
      data: data,
      color: _yellow,
    );
  }

  /// Log error messages with optional error object and stack trace
  static void error(
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    _log(
      level: 'ERROR',
      message: message,
      data: error,
      color: _red,
      stackTrace: stackTrace,
    );
  }

  /// Log fatal errors (critical errors that may crash the app)
  static void fatal(
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    _log(
      level: 'FATAL',
      message: message,
      data: error,
      color: _magenta,
      stackTrace: stackTrace,
    );
  }

  /// Log network requests
  static void network(String method, String url, [Map<String, dynamic>? data]) {
    if (kDebugMode) {
      _log(
        level: 'NETWORK',
        message: '$method $url',
        data: data,
        color: _blue,
      );
    }
  }

  /// Log user actions for analytics
  static void userAction(String action, [Map<String, dynamic>? parameters]) {
    _log(
      level: 'USER_ACTION',
      message: action,
      data: parameters,
      color: _white,
    );
  }

  /// Log performance metrics
  static void performance(String operation, Duration duration, [Object? data]) {
    _log(
      level: 'PERFORMANCE',
      message: '$operation took ${duration.inMilliseconds}ms',
      data: data,
      color: _cyan,
    );
  }

  /// Internal logging method
  static void _log({
    required String level,
    required String message,
    Object? data,
    String color = _white,
    StackTrace? stackTrace,
  }) {
    final timestamp = DateTime.now().toIso8601String();
    final logMessage = '[$_appName] [$level] $message';
    
    if (kDebugMode) {
      // Colored console output for debug mode
      print('$color$_bold$timestamp $_reset$color$logMessage$_reset');
      
      if (data != null) {
        print('$color  Data: $data$_reset');
      }
      
      if (stackTrace != null) {
        print('$color  Stack Trace:$_reset');
        print('$color$stackTrace$_reset');
      }
    } else {
      // Use developer.log for release mode (better performance)
      developer.log(
        message,
        time: DateTime.now(),
        level: _getLevelValue(level),
        name: '$_appName.$level',
        error: data,
        stackTrace: stackTrace,
      );
    }
  }

  /// Convert log level string to numeric value
  static int _getLevelValue(String level) {
    switch (level) {
      case 'DEBUG':
        return 500;
      case 'INFO':
        return 800;
      case 'WARNING':
        return 900;
      case 'ERROR':
        return 1000;
      case 'FATAL':
        return 1200;
      case 'NETWORK':
        return 600;
      case 'USER_ACTION':
        return 700;
      case 'PERFORMANCE':
        return 550;
      default:
        return 800;
    }
  }

  /// Log app lifecycle events
  static void lifecycle(String event, [Map<String, dynamic>? data]) {
    info('App Lifecycle: $event', data);
  }

  /// Log authentication events
  static void auth(String event, [String? userId]) {
    info('Auth: $event', userId != null ? {'userId': userId} : null);
  }

  /// Log order events
  static void order(String event, String orderId, [Map<String, dynamic>? data]) {
    info('Order: $event', {'orderId': orderId, ...?data});
  }

  /// Log delivery events
  static void delivery(String event, String deliveryId, [Map<String, dynamic>? data]) {
    info('Delivery: $event', {'deliveryId': deliveryId, ...?data});
  }

  /// Log payment events
  static void payment(String event, [Map<String, dynamic>? data]) {
    info('Payment: $event', data);
  }

  /// Log location events
  static void location(String event, [Map<String, dynamic>? coordinates]) {
    debug('Location: $event', coordinates);
  }

  /// Log WebSocket events
  static void websocket(String event, [Object? data]) {
    debug('WebSocket: $event', data);
  }

  /// Log database operations
  static void database(String operation, String table, [Object? data]) {
    debug('Database: $operation on $table', data);
  }

  /// Log cache operations
  static void cache(String operation, String key, [Object? data]) {
    debug('Cache: $operation for $key', data);
  }

  /// Log feature flag events
  static void featureFlag(String flag, bool enabled, [String? userId]) {
    info('Feature Flag: $flag = $enabled', userId != null ? {'userId': userId} : null);
  }

  /// Log crash events (for crash reporting)
  static void crash(String message, Object error, StackTrace stackTrace) {
    fatal('CRASH: $message', error, stackTrace);
    
    // In a real app, you would send this to a crash reporting service
    // like Firebase Crashlytics, Sentry, etc.
  }

  /// Log custom events with structured data
  static void custom(
    String category,
    String event,
    Map<String, dynamic>? parameters,
  ) {
    info('$category: $event', parameters);
  }

  /// Measure and log execution time of a function
  static T measureTime<T>(String operation, T Function() function) {
    final stopwatch = Stopwatch()..start();
    try {
      final result = function();
      stopwatch.stop();
      performance(operation, stopwatch.elapsed);
      return result;
    } catch (error, stackTrace) {
      stopwatch.stop();
      AppLogger.error('Error in $operation after ${stopwatch.elapsed}', error, stackTrace);
      rethrow;
    }
  }

  /// Measure and log execution time of an async function
  static Future<T> measureTimeAsync<T>(
    String operation,
    Future<T> Function() function,
  ) async {
    final stopwatch = Stopwatch()..start();
    try {
      final result = await function();
      stopwatch.stop();
      performance(operation, stopwatch.elapsed);
      return result;
    } catch (error, stackTrace) {
      stopwatch.stop();
      AppLogger.error('Error in $operation after ${stopwatch.elapsed}', error, stackTrace);
      rethrow;
    }
  }
}

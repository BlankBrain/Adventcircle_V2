import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

class Logger {
  Logger._();
  
  static const String _defaultTag = 'AdventCircle';
  static bool _enableLogging = kDebugMode;
  
  // ANSI color codes for terminal output
  static const String _reset = '\x1B[0m';
  static const String _red = '\x1B[31m';
  static const String _green = '\x1B[32m';
  static const String _yellow = '\x1B[33m';
  static const String _blue = '\x1B[34m';
  static const String _magenta = '\x1B[35m';
  static const String _cyan = '\x1B[36m';
  static const String _white = '\x1B[37m';
  
  static void setLoggingEnabled(bool enabled) {
    _enableLogging = enabled;
  }
  
  static void d(dynamic message, {String? tag, StackTrace? stackTrace}) {
    _log(message, tag: tag ?? _defaultTag, color: _blue, level: 'DEBUG', stackTrace: stackTrace);
  }
  
  static void i(dynamic message, {String? tag, StackTrace? stackTrace}) {
    _log(message, tag: tag ?? _defaultTag, color: _green, level: 'INFO', stackTrace: stackTrace);
  }
  
  static void w(dynamic message, {String? tag, StackTrace? stackTrace}) {
    _log(message, tag: tag ?? _defaultTag, color: _yellow, level: 'WARN', stackTrace: stackTrace);
  }
  
  static void e(dynamic message, {String? tag, StackTrace? stackTrace, Object? error}) {
    _log(
      message, 
      tag: tag ?? _defaultTag, 
      color: _red, 
      level: 'ERROR', 
      stackTrace: stackTrace,
      error: error,
    );
  }
  
  static void v(dynamic message, {String? tag, StackTrace? stackTrace}) {
    _log(message, tag: tag ?? _defaultTag, color: _cyan, level: 'VERBOSE', stackTrace: stackTrace);
  }
  
  static void wtf(dynamic message, {String? tag, StackTrace? stackTrace}) {
    _log(message, tag: tag ?? _defaultTag, color: _magenta, level: 'WTF', stackTrace: stackTrace);
  }
  
  static void _log(
    dynamic message, {
    required String tag,
    required String color,
    required String level,
    StackTrace? stackTrace,
    Object? error,
  }) {
    if (!_enableLogging) return;
    
    final String timestamp = DateTime.now().toIso8601String();
    final String logMessage = _formatMessage(message);
    final String formattedLog = '$color[$timestamp] [$level] [$tag] $logMessage$_reset';
    
    if (kDebugMode) {
      developer.log(
        logMessage,
        name: tag,
        time: DateTime.now(),
        level: _getLogLevel(level),
        error: error,
        stackTrace: stackTrace,
      );
      
      // Also print to console with colors
      debugPrint(formattedLog);
      
      if (error != null) {
        debugPrint('$color[ERROR DETAILS] $error$_reset');
      }
      
      if (stackTrace != null) {
        debugPrint('$color[STACK TRACE]\n$stackTrace$_reset');
      }
    }
  }
  
  static String _formatMessage(dynamic message) {
    if (message is String) {
      return message;
    } else if (message is Map || message is List) {
      try {
        return message.toString();
      } catch (e) {
        return 'Error formatting message: $e';
      }
    } else {
      return message.toString();
    }
  }
  
  static int _getLogLevel(String level) {
    switch (level) {
      case 'VERBOSE':
        return 300;
      case 'DEBUG':
        return 500;
      case 'INFO':
        return 800;
      case 'WARN':
        return 900;
      case 'ERROR':
        return 1000;
      case 'WTF':
        return 1200;
      default:
        return 0;
    }
  }
  
  // Network logging
  static void network({
    required String method,
    required String url,
    Map<String, dynamic>? headers,
    dynamic body,
    int? statusCode,
    dynamic response,
    Duration? duration,
  }) {
    if (!_enableLogging) return;
    
    final StringBuffer buffer = StringBuffer();
    buffer.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    buffer.writeln('🌐 NETWORK REQUEST');
    buffer.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    buffer.writeln('METHOD: $method');
    buffer.writeln('URL: $url');
    
    if (headers != null && headers.isNotEmpty) {
      buffer.writeln('HEADERS: $headers');
    }
    
    if (body != null) {
      buffer.writeln('BODY: $body');
    }
    
    if (statusCode != null) {
      buffer.writeln('STATUS CODE: $statusCode');
    }
    
    if (response != null) {
      buffer.writeln('RESPONSE: $response');
    }
    
    if (duration != null) {
      buffer.writeln('DURATION: ${duration.inMilliseconds}ms');
    }
    
    buffer.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    
    if (statusCode != null && statusCode >= 400) {
      e(buffer.toString(), tag: 'NETWORK');
    } else {
      i(buffer.toString(), tag: 'NETWORK');
    }
  }
  
  // Performance logging
  static Stopwatch startTimer(String operation) {
    final stopwatch = Stopwatch()..start();
    v('Started: $operation', tag: 'PERFORMANCE');
    return stopwatch;
  }
  
  static void endTimer(Stopwatch stopwatch, String operation) {
    stopwatch.stop();
    i('Completed: $operation in ${stopwatch.elapsedMilliseconds}ms', tag: 'PERFORMANCE');
  }
  
  // Analytics logging
  static void analytics(String event, {Map<String, dynamic>? parameters}) {
    if (!_enableLogging) return;
    
    final StringBuffer buffer = StringBuffer();
    buffer.writeln('📊 ANALYTICS EVENT: $event');
    
    if (parameters != null && parameters.isNotEmpty) {
      buffer.writeln('Parameters: $parameters');
    }
    
    i(buffer.toString(), tag: 'ANALYTICS');
  }
}
import 'dart:developer' as developer;

/// Simple logger utility for debugging
class Logger {
  // Private constructor
  Logger._();

  /// Log levels
  static const String _debugLevel = '🐛 DEBUG';
  static const String _infoLevel = 'ℹ️ INFO';
  static const String _warningLevel = '⚠️ WARNING';
  static const String _errorLevel = '❌ ERROR';
  static const String _successLevel = '✅ SUCCESS';

  /// Debug log
  static void debug(String message, {String? tag}) {
    _log(_debugLevel, message, tag: tag);
  }

  /// Info log
  static void info(String message, {String? tag}) {
    _log(_infoLevel, message, tag: tag);
  }

  /// Warning log
  static void warning(String message, {String? tag}) {
    _log(_warningLevel, message, tag: tag);
  }

  /// Error log
  static void error(String message, {Object? error, StackTrace? stackTrace, String? tag}) {
    _log(_errorLevel, message, tag: tag);
    if (error != null) {
      developer.log(
        'Error details: $error',
        name: tag ?? 'Andy',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// Success log
  static void success(String message, {String? tag}) {
    _log(_successLevel, message, tag: tag);
  }

  /// Internal log method
  static void _log(String level, String message, {String? tag}) {
    final timestamp = DateTime.now().toString().substring(11, 19);
    final tagStr = tag != null ? '[$tag]' : '';
    developer.log(
      '[$timestamp] $level $tagStr $message',
      name: 'Andy',
    );
  }

  /// Log API request
  static void apiRequest(String method, String endpoint, {Map<String, dynamic>? body}) {
    debug('API Request: $method $endpoint${body != null ? '\nBody: $body' : ''}', tag: 'API');
  }

  /// Log API response
  static void apiResponse(int statusCode, String endpoint, {dynamic body}) {
    if (statusCode >= 200 && statusCode < 300) {
      success('API Response: $statusCode $endpoint', tag: 'API');
    } else {
      error('API Response: $statusCode $endpoint', tag: 'API');
    }
  }

  /// Log permission request
  static void permissionRequest(String permission) {
    info('Requesting permission: $permission', tag: 'Permission');
  }

  /// Log permission result
  static void permissionResult(String permission, bool granted) {
    if (granted) {
      success('Permission granted: $permission', tag: 'Permission');
    } else {
      warning('Permission denied: $permission', tag: 'Permission');
    }
  }
}

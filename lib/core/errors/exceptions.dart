/// Custom exceptions for the application
abstract class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;

  AppException({
    required this.message,
    this.code,
    this.originalError,
  });

  @override
  String toString() => 'AppException: $message${code != null ? ' ($code)' : ''}';
}

/// Server/API related exceptions
class ServerException extends AppException {
  ServerException({
    required super.message,
    super.code,
    super.originalError,
  });
}

/// Network connectivity exceptions
class NetworkException extends AppException {
  NetworkException({
    String message = 'No internet connection',
    super.code,
    super.originalError,
  }) : super(message: message);
}

/// Local cache/storage exceptions
class CacheException extends AppException {
  CacheException({
    required super.message,
    super.code,
    super.originalError,
  });
}

/// Permission related exceptions
class PermissionException extends AppException {
  PermissionException({
    required super.message,
    super.code,
    super.originalError,
  });
}

/// Audio/voice related exceptions
class AudioException extends AppException {
  AudioException({
    required super.message,
    super.code,
    super.originalError,
  });
}

/// API key not configured exception
class ConfigurationException extends AppException {
  ConfigurationException({
    required super.message,
    super.code,
    super.originalError,
  });
}

/// Parsing/serialization exceptions
class ParsingException extends AppException {
  ParsingException({
    required super.message,
    super.code,
    super.originalError,
  });
}

/// Timeout exceptions
class TimeoutException extends AppException {
  TimeoutException({
    String message = 'Request timed out',
    super.code,
    super.originalError,
  }) : super(message: message);
}

import 'package:equatable/equatable.dart';

/// Base class for failures
abstract class Failure extends Equatable {
  final String message;
  final String? code;

  const Failure({
    required this.message,
    this.code,
  });

  @override
  List<Object?> get props => [message, code];

  @override
  String toString() => 'Failure: $message${code != null ? ' ($code)' : ''}';
}

/// Server/API failures
class ServerFailure extends Failure {
  const ServerFailure({
    required super.message,
    super.code,
  });
}

/// Network connectivity failures
class NetworkFailure extends Failure {
  const NetworkFailure({
    String message = 'No internet connection. Please check your network.',
    super.code,
  }) : super(message: message);
}

/// Local cache/storage failures
class CacheFailure extends Failure {
  const CacheFailure({
    required super.message,
    super.code,
  });
}

/// Permission related failures
class PermissionFailure extends Failure {
  const PermissionFailure({
    required super.message,
    super.code,
  });
}

/// Audio/voice related failures
class AudioFailure extends Failure {
  const AudioFailure({
    required super.message,
    super.code,
  });
}

/// Configuration failures (missing API keys, etc.)
class ConfigurationFailure extends Failure {
  const ConfigurationFailure({
    required super.message,
    super.code,
  });
}

/// Parsing/serialization failures
class ParsingFailure extends Failure {
  const ParsingFailure({
    required super.message,
    super.code,
  });
}

/// Timeout failures
class TimeoutFailure extends Failure {
  const TimeoutFailure({
    String message = 'Request timed out. Please try again.',
    super.code,
  }) : super(message: message);
}

/// Unexpected/unknown failures
class UnexpectedFailure extends Failure {
  const UnexpectedFailure({
    String message = 'An unexpected error occurred',
    super.code,
  }) : super(message: message);
}

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';

/// Abstract interface for speech-to-text service
abstract class SpeechService {
  /// Initialize the speech recognition
  Future<Either<Failure, void>> initialize();

  /// Start listening for speech
  Future<Either<Failure, Stream<String>>> startListening();

  /// Stop listening
  Future<Either<Failure, void>> stopListening();

  /// Check if speech recognition is available
  Future<bool> isAvailable();

  /// Check if currently listening
  bool get isListening;

  /// Cancel listening
  Future<void> cancel();
}

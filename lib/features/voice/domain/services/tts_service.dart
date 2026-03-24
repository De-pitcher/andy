import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';

/// Abstract interface for text-to-speech service
abstract class TtsService {
  /// Initialize the TTS service
  Future<Either<Failure, void>> initialize();

  /// Speak the given text
  Future<Either<Failure, void>> speak(String text);

  /// Stop speaking
  Future<Either<Failure, void>> stop();

  /// Set speech rate (0.0 to 1.0)
  Future<Either<Failure, void>> setSpeechRate(double rate);

  /// Set voice pitch (0.5 to 2.0)
  Future<Either<Failure, void>> setPitch(double pitch);

  /// Set volume (0.0 to 1.0)
  Future<Either<Failure, void>> setVolume(double volume);

  /// Get available voices
  Future<Either<Failure, List<Map<String, String>>>> getVoices();

  /// Set voice by name
  Future<Either<Failure, void>> setVoice(Map<String, String> voice);

  /// Check if currently speaking
  bool get isSpeaking;
}

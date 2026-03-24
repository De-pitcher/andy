import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/services/speech_service.dart';

/// Implementation of SpeechService using speech_to_text package
class SpeechServiceImpl implements SpeechService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  final StreamController<String> _resultController = StreamController<String>.broadcast();
  bool _isListening = false;
  Timer? _silenceTimer;
  String _lastTranscript = '';

  @override
  Future<Either<Failure, void>> initialize() async {
    try {
      Logger.info('Initializing speech recognition', tag: 'SpeechService');
      final available = await _speech.initialize(
        onError: (error) {
          Logger.error('Speech recognition error', error: error, tag: 'SpeechService');
          _resultController.addError(AudioException(message: error.errorMsg));
        },
        onStatus: (status) {
          Logger.debug('Speech recognition status: $status', tag: 'SpeechService');
          if (status == 'done' || status == 'notListening') {
            _isListening = false;
          }
        },
      );

      if (!available) {
        throw AudioException(message: 'Speech recognition not available');
      }

      Logger.success('Speech recognition initialized', tag: 'SpeechService');
      return const Right(null);
    } on AudioException catch (e) {
      return Left(AudioFailure(message: e.message));
    } catch (e) {
      Logger.error('Failed to initialize speech recognition', error: e, tag: 'SpeechService');
      return Left(AudioFailure(message: 'Failed to initialize speech recognition'));
    }
  }

  @override
  Future<Either<Failure, Stream<String>>> startListening() async {
    try {
      if (_isListening) {
        Logger.warning('Already listening', tag: 'SpeechService');
        return Right(_resultController.stream);
      }

      Logger.info('Starting to listen', tag: 'SpeechService');
      _lastTranscript = '';

      await _speech.listen(
        onResult: (result) {
          final text = result.recognizedWords;
          Logger.debug('Recognized: $text (final: ${result.finalResult})', tag: 'SpeechService');

          // Emit the latest transcript for display
          if (text.isNotEmpty) {
            _resultController.add(text);
            _lastTranscript = text;
            
            // Reset silence timer on new speech
            _resetSilenceTimer();
          }
        },
        listenMode: stt.ListenMode.confirmation,
        cancelOnError: true,
        partialResults: true,
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 5),  // Device-level pause detection (less reliable)
      );

      _isListening = true;
      
      // Start silence detection timer
      _startSilenceTimer();
      
      return Right(_resultController.stream);
    } catch (e) {
      Logger.error('Failed to start listening', error: e, tag: 'SpeechService');
      return Left(AudioFailure(message: 'Failed to start listening'));
    }
  }

  /// Start timer to detect silence
  void _startSilenceTimer() {
    _resetSilenceTimer();
  }

  /// Reset the silence timer - called when new speech is detected
  void _resetSilenceTimer() {
    _silenceTimer?.cancel();
    _silenceTimer = Timer(const Duration(seconds: 2), () {
      
      // Cancel silence timer
      _cancelSilenceTimer();
      
      Logger.info('2 seconds of silence detected, auto-stopping', tag: 'SpeechService');
      if (_isListening && _lastTranscript.isNotEmpty) {
        stopListening();
      }
    });
  }

  /// Cancel the silence timer
  void _cancelSilenceTimer() {
    _silenceTimer?.cancel();
    _silenceTimer = null;
  }

  @override
  Future<Either<Failure, void>> stopListening() async {
    try {
      if (!_isListening) {
        return const Right(null);
      }

      Logger.info('Stopping listening', tag: 'SpeechService');
      _cancelSilenceTimer();  // Cancel timer when manually stopping
      await _speech.stop();
      _isListening = false;
      return const Right(null);
    } catch (e) {
      Logger.error('Failed to stop listening', error: e, tag: 'SpeechService');
      return Left(AudioFailure(message: 'Failed to stop listening'));
    }
  }

  @override
  Future<bool> isAvailable() async {
    try {
      return await _speech.initialize();
    } catch (e) {
      return false;
    }
  }

  @override
  bool get isListening => _isListening;

  @override
  Future<void> cancel() async {
    Logger.info('Cancelling speech recognition', tag: 'SpeechService');
    _cancelSilenceTimer();
    await _speech.cancel();
    _isListening = false;
  }

  /// Dispose resources
  void dispose() {
    _cancelSilenceTimer();
    _resultController.close();
  }
}

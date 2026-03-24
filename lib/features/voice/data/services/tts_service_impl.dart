import 'package:dartz/dartz.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/services/tts_service.dart';

/// Implementation of TtsService using flutter_tts package
class TtsServiceImpl implements TtsService {
  final FlutterTts _flutterTts = FlutterTts();
  bool _isSpeaking = false;

  @override
  Future<Either<Failure, void>> initialize() async {
    try {
      Logger.info('Initializing TTS', tag: 'TtsService');

      // Set default language
      await _flutterTts.setLanguage(AppConstants.defaultLocale);

      // Set default speech rate
      await _flutterTts.setSpeechRate(AppConstants.defaultSpeechRate);

      // Set default pitch
      await _flutterTts.setPitch(AppConstants.defaultVoicePitch);

      // Set default volume
      await _flutterTts.setVolume(AppConstants.defaultVoiceVolume);

      // Set up completion handlers
      _flutterTts.setCompletionHandler(() {
        Logger.debug('TTS completed', tag: 'TtsService');
        _isSpeaking = false;
      });

      _flutterTts.setErrorHandler((msg) {
        Logger.error('TTS error: $msg', tag: 'TtsService');
        _isSpeaking = false;
      });

      _flutterTts.setCancelHandler(() {
        Logger.debug('TTS cancelled', tag: 'TtsService');
        _isSpeaking = false;
      });

      Logger.success('TTS initialized', tag: 'TtsService');
      return const Right(null);
    } catch (e) {
      Logger.error('Failed to initialize TTS', error: e, tag: 'TtsService');
      return Left(AudioFailure(message: 'Failed to initialize text-to-speech'));
    }
  }

  @override
  Future<Either<Failure, void>> speak(String text) async {
    try {
      if (text.isEmpty) {
        return Left(AudioFailure(message: 'Text is empty'));
      }

      Logger.info('Speaking: ${text.substring(0, text.length > 50 ? 50 : text.length)}...', tag: 'TtsService');
      
      _isSpeaking = true;
      await _flutterTts.speak(text);
      
      return const Right(null);
    } catch (e) {
      Logger.error('Failed to speak', error: e, tag: 'TtsService');
      _isSpeaking = false;
      return Left(AudioFailure(message: 'Failed to speak text'));
    }
  }

  @override
  Future<Either<Failure, void>> stop() async {
    try {
      Logger.info('Stopping TTS', tag: 'TtsService');
      await _flutterTts.stop();
      _isSpeaking = false;
      return const Right(null);
    } catch (e) {
      Logger.error('Failed to stop TTS', error: e, tag: 'TtsService');
      return Left(AudioFailure(message: 'Failed to stop speaking'));
    }
  }

  @override
  Future<Either<Failure, void>> setSpeechRate(double rate) async {
    try {
      final clampedRate = rate.clamp(0.0, 1.0);
      await _flutterTts.setSpeechRate(clampedRate);
      Logger.debug('Speech rate set to: $clampedRate', tag: 'TtsService');
      return const Right(null);
    } catch (e) {
      Logger.error('Failed to set speech rate', error: e, tag: 'TtsService');
      return Left(AudioFailure(message: 'Failed to set speech rate'));
    }
  }

  @override
  Future<Either<Failure, void>> setPitch(double pitch) async {
    try {
      final clampedPitch = pitch.clamp(0.5, 2.0);
      await _flutterTts.setPitch(clampedPitch);
      Logger.debug('Pitch set to: $clampedPitch', tag: 'TtsService');
      return const Right(null);
    } catch (e) {
      Logger.error('Failed to set pitch', error: e, tag: 'TtsService');
      return Left(AudioFailure(message: 'Failed to set voice pitch'));
    }
  }

  @override
  Future<Either<Failure, void>> setVolume(double volume) async {
    try {
      final clampedVolume = volume.clamp(0.0, 1.0);
      await _flutterTts.setVolume(clampedVolume);
      Logger.debug('Volume set to: $clampedVolume', tag: 'TtsService');
      return const Right(null);
    } catch (e) {
      Logger.error('Failed to set volume', error: e, tag: 'TtsService');
      return Left(AudioFailure(message: 'Failed to set volume'));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, String>>>> getVoices() async {
    try {
      final voices = await _flutterTts.getVoices;
      if (voices == null) {
        return const Right([]);
      }

      final voiceList = List<Map<String, String>>.from(
        voices.map((voice) => Map<String, String>.from(voice as Map)),
      );

      Logger.debug('Found ${voiceList.length} voices', tag: 'TtsService');
      return Right(voiceList);
    } catch (e) {
      Logger.error('Failed to get voices', error: e, tag: 'TtsService');
      return Left(AudioFailure(message: 'Failed to get available voices'));
    }
  }

  @override
  Future<Either<Failure, void>> setVoice(Map<String, String> voice) async {
    try {
      await _flutterTts.setVoice(voice);
      Logger.info('Voice set to: ${voice['name']}', tag: 'TtsService');
      return const Right(null);
    } catch (e) {
      Logger.error('Failed to set voice', error: e, tag: 'TtsService');
      return Left(AudioFailure(message: 'Failed to set voice'));
    }
  }

  @override
  bool get isSpeaking => _isSpeaking;
}

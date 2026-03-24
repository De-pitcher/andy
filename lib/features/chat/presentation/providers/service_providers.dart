import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../voice/data/services/openai_service_impl.dart';
import '../../../voice/data/services/speech_service_impl.dart';
import '../../../voice/data/services/tts_service_impl.dart';
import '../../../voice/domain/services/ai_service.dart';
import '../../../voice/domain/services/speech_service.dart';
import '../../../voice/domain/services/tts_service.dart';
import '../../data/repositories/conversation_repository_impl.dart';
import '../../domain/repositories/conversation_repository.dart';

/// Provider for Speech Service
final speechServiceProvider = Provider<SpeechService>((ref) {
  return SpeechServiceImpl();
});

/// Provider for TTS Service
final ttsServiceProvider = Provider<TtsService>((ref) {
  return TtsServiceImpl();
});

/// Provider for AI Service
final aiServiceProvider = Provider<AiService>((ref) {
  return OpenAiServiceImpl();
});

/// Provider for Conversation Repository
final conversationRepositoryProvider = Provider<ConversationRepository>((ref) {
  return ConversationRepositoryImpl();
});

import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/conversation.dart';
import '../../domain/entities/message.dart';
import 'service_providers.dart';

/// Chat state
class ChatState extends Equatable {
  final Conversation conversation;
  final bool isListening;
  final bool isSpeaking;
  final bool isProcessing;
  final  String? error;
  final String? currentTranscript;

  const ChatState({
    required this.conversation,
    this.isListening = false,
    this.isSpeaking = false,
    this.isProcessing = false,
    this.error,
    this.currentTranscript,
  });

  factory ChatState.initial() => ChatState(
        conversation: Conversation.empty(),
      );

  ChatState copyWith({
    Conversation? conversation,
    bool? isListening,
    bool? isSpeaking,
    bool? isProcessing,
    String? error,
    String? currentTranscript,
    bool clearError = false,
    bool clearTranscript = false,
  }) {
    return ChatState(
      conversation: conversation ?? this.conversation,
      isListening: isListening ?? this.isListening,
      isSpeaking: isSpeaking ?? this.isSpeaking,
      isProcessing: isProcessing ?? this.isProcessing,
      error: clearError ? null : (error ?? this.error),
      currentTranscript: clearTranscript ? null : (currentTranscript ?? this.currentTranscript),
    );
  }

  @override
  List<Object?> get props => [conversation, isListening, isSpeaking, isProcessing, error, currentTranscript];
}

/// Chat notifier
class ChatNotifier extends StateNotifier<ChatState> {
  final Ref _ref;

  ChatNotifier(this._ref) : super(ChatState.initial()) {
    _initialize();
  }

  Future<void> _initialize() async {
    Logger.info('Initializing chat', tag: 'ChatNotifier');
    
    // Initialize services
    final speechService = _ref.read(speechServiceProvider);
    final ttsService = _ref.read(ttsServiceProvider);
    
    await speechService.initialize();
    await ttsService.initialize();
  }

  /// Start listening for voice input
  Future<void> startListening() async {
    Logger.info('Starting voice input', tag: 'ChatNotifier');
    
    state = state.copyWith(isListening: true, clearError: true, clearTranscript: true);

    final speechService = _ref.read(speechServiceProvider);
    final result = await speechService.startListening();

    result.fold(
      (failure) {
        Logger.error('Failed to start listening', error: failure, tag: 'ChatNotifier');
        state = state.copyWith(
          isListening: false,
          error: failure.message,
        );
      },
      (stream) {
        stream.listen(
          (transcript) {
            Logger.debug('Transcript: $transcript', tag: 'ChatNotifier');
            // Only update the transcript display, don't send yet
            state = state.copyWith(currentTranscript: transcript);
          },
          onError: (error) {
            Logger.error('Speech recognition error', error: error, tag: 'ChatNotifier');
            state = state.copyWith(
              isListening: false,
              error: 'Speech recognition failed',
            );
          },
        );
      },
    );
  }

  /// Stop listening
  Future<void> stopListening() async {
    if (!state.isListening) {
      // Already stopped, prevent duplicate sends
      return;
    }
    
    Logger.info('Stopping voice input', tag: 'ChatNotifier');
    
    final speechService = _ref.read(speechServiceProvider);
    await speechService.stopListening();
    
    // Get the final transcript before clearing
    final finalTranscript = state.currentTranscript;
    
    // Update state to not listening and clear transcript
    state = state.copyWith(isListening: false, clearTranscript: true);
    
    // Process the transcript if any (only once)
    if (finalTranscript != null && finalTranscript.trim().isNotEmpty) {
      await _sendMessage(finalTranscript);
    }
  }

  /// Send message to AI
  Future<void> _sendMessage(String text) async {
    Logger.info('Sending message: $text', tag: 'ChatNotifier');
    
    if (text.trim().isEmpty) {
      Logger.warning('Attempted to send empty message', tag: 'ChatNotifier');
      return;
    }

    // Prevent duplicate sends - check if we're already processing
    if (state.isProcessing) {
      Logger.warning('Already processing a message, ignoring duplicate', tag: 'ChatNotifier');
      return;
    }

    // Prevent duplicate sends - check if last user message was the same
    final userMessages = state.conversation.messages.where((msg) => msg.isUser).toList();
    
    if (userMessages.isNotEmpty) {
      final lastUserMessage = userMessages.last;
      if (lastUserMessage.content.trim() == text.trim()) {
        Logger.warning('Duplicate message detected, ignoring: $text', tag: 'ChatNotifier');
        return;
      }
    }

    // Add user message
    final userMessage = Message.user(text);
    final conversationRepo = _ref.read(conversationRepositoryProvider);
    
    final saveResult = await conversationRepo.saveMessage(userMessage);
    saveResult.fold(
      (failure) {
        state = state.copyWith(error: failure.message);
        return;
      },
      (conversation) {
        state = state.copyWith(conversation: conversation, isProcessing: true);
      },
    );

    // Get AI response
    final aiService = _ref.read(aiServiceProvider);
    
    // Build conversation history for context
    final history = state.conversation.messages
        .map((msg) => {
              'role': msg.isUser ? 'user' : 'assistant',
              'content': msg.content,
            })
        .toList();

    final result = await aiService.sendMessage(text, conversationHistory: history);

    result.fold(
      (failure) {
        Logger.error('Failed to get AI response', error: failure, tag: 'ChatNotifier');
        state = state.copyWith(
          isProcessing: false,
          error: failure.message,
        );
      },
      (response) async {
        Logger.success('Got AI response', tag: 'ChatNotifier');
        
        // Add AI message
        final aiMessage = Message.ai(response);
        final saveResult = await conversationRepo.saveMessage(aiMessage);
        
        saveResult.fold(
          (failure) {
            state = state.copyWith(
              isProcessing: false,
              error: failure.message,
            );
          },
          (conversation) {
            state = state.copyWith(
              conversation: conversation,
              isProcessing: false,
            );
            
            // Speak the response
            _speakResponse(response);
          },
        );
      },
    );
  }

  /// Speak AI response
  Future<void> _speakResponse(String text) async {
    Logger.info('Speaking response', tag: 'ChatNotifier');
    
    state = state.copyWith(isSpeaking: true);
    
    final ttsService = _ref.read(ttsServiceProvider);
    final result = await ttsService.speak(text);

    result.fold(
      (failure) {
        Logger.error('Failed to speak', error: failure, tag: 'ChatNotifier');
        state = state.copyWith(isSpeaking: false);
      },
      (_) {
        // Speaking started, will be set to false when TTS completes
        // For now, simulate completion after a delay
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            state = state.copyWith(isSpeaking: false);
          }
        });
      },
    );
  }

  /// Send text message (for future text input)
  Future<void> sendTextMessage(String text) async {
    await _sendMessage(text);
  }

  /// Clear error
  void clearError() {
    state = state.copyWith(clearError: true);
  }

  /// New conversation
  Future<void> newConversation() async {
    Logger.info('Starting new conversation', tag: 'ChatNotifier');
    
    final conversationRepo = _ref.read(conversationRepositoryProvider);
    final result = await conversationRepo.createConversation();
    
    result.fold(
      (failure) {
        state = state.copyWith(error: failure.message);
      },
      (conversation) {
        state = state.copyWith(
          conversation: conversation,
          clearError: true,
          clearTranscript: true,
        );
      },
    );
  }
}

/// Chat provider
final chatProvider = StateNotifierProvider<ChatNotifier, ChatState>((ref) {
  return ChatNotifier(ref);
});

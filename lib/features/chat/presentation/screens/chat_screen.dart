import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/theme_constants.dart';
import '../../../../core/utils/permissions_helper.dart';
import '../../../../shared/extensions/context_extensions.dart';
import '../../../../shared/widgets/error_message.dart';
import '../providers/chat_provider.dart';
import '../widgets/message_bubble.dart';
import '../widgets/microphone_button.dart';

/// Main chat screen with voice interaction
class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      Future.delayed(const Duration(milliseconds: 100), () {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: ThemeConstants.mediumAnimation,
          curve: Curves.easeOut,
        );
      });
    }
  }

  Future<void> _handleMicrophonePress() async {
    final chatNotifier = ref.read(chatProvider.notifier);
    final chatState = ref.read(chatProvider);

    if (chatState.isListening) {
      // Stop listening
      await chatNotifier.stopListening();
    } else {
      // Check microphone permission
      final hasPermission = await PermissionsHelper.hasMicrophonePermission();
      
      if (!hasPermission) {
        final granted = await PermissionsHelper.requestMicrophonePermission();
        
        if (!granted) {
          if (mounted) {
            context.showErrorSnackBar(
              'Microphone permission is required for voice input',
            );
          }
          return;
        }
      }

      // Start listening
      await chatNotifier.startListening();
    }
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatProvider);

    // Auto-scroll when new messages arrive
    ref.listen<ChatState>(chatProvider, (previous, next) {
      if (next.conversation.messages.length > (previous?.conversation.messages.length ?? 0)) {
        _scrollToBottom();
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Andy'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              ref.read(chatProvider.notifier).newConversation();
            },
            tooltip: 'New Conversation',
          ),
        ],
      ),
      body: Column(
        children: [
          // Error banner
          if (chatState.error != null)
            InlineErrorMessage(
              message: chatState.error!,
              onDismiss: () {
                ref.read(chatProvider.notifier).clearError();
              },
            ),

          // Transcript display
          if (chatState.currentTranscript != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(ThemeConstants.spacingMedium),
              color: ThemeConstants.primaryColor.withOpacity(0.1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.mic,
                        size: 16,
                        color: ThemeConstants.primaryColor,
                      ),
                      const SizedBox(width: ThemeConstants.spacingSmall),
                      Text(
                        'Listening... (stop speaking to send)',
                        style: TextStyle(
                          fontSize: ThemeConstants.fontSizeSmall,
                          color: ThemeConstants.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: ThemeConstants.spacingXSmall),
                  Text(
                    chatState.currentTranscript!,
                    style: const TextStyle(
                      fontSize: ThemeConstants.fontSizeMedium,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),

          // Messages list
          Expanded(
            child: chatState.conversation.messages.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(
                      vertical: ThemeConstants.spacingMedium,
                    ),
                    itemCount: chatState.conversation.messages.length,
                    itemBuilder: (context, index) {
                      final message = chatState.conversation.messages[index];
                      return MessageBubble(message: message);
                    },
                  ),
          ),

          // Status indicator
          if (chatState.isProcessing)
            Padding(
              padding: const EdgeInsets.all(ThemeConstants.spacingMedium),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        ThemeConstants.primaryColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: ThemeConstants.spacingSmall),
                  const Text('Thinking...'),
                ],
              ),
            ),

          if (chatState.isSpeaking)
            Padding(
              padding: const EdgeInsets.all(ThemeConstants.spacingMedium),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.volume_up, size: 16),
                  SizedBox(width: ThemeConstants.spacingSmall),
                  Text('Speaking...'),
                ],
              ),
            ),

          // Microphone button
          Padding(
            padding: const EdgeInsets.all(ThemeConstants.spacingLarge),
            child: Column(
              children: [
                Tooltip(
                  message: chatState.isListening 
                      ? 'Tap to stop or wait for auto-stop'
                      : 'Tap to start speaking',
                  child: AnimatedMicrophoneButton(
                    isListening: chatState.isListening,
                    isEnabled: !chatState.isProcessing && !chatState.isSpeaking,
                    onPressed: _handleMicrophonePress,
                  ),
                ),
                if (chatState.isListening) ...[
                  const SizedBox(height: ThemeConstants.spacingSmall),
                  Text(
                    'Speaking... (auto-stops after 2s silence)',
                    style: TextStyle(
                      fontSize: ThemeConstants.fontSizeSmall,
                      color: ThemeConstants.textSecondaryColor,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(ThemeConstants.spacingLarge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.mic_none,
              size: 80,
              color: ThemeConstants.primaryColor.withOpacity(0.5),
            ),
            const SizedBox(height: ThemeConstants.spacingLarge),
            Text(
              'Tap the microphone to start',
              style: TextStyle(
                fontSize: ThemeConstants.fontSizeLarge,
                color: ThemeConstants.textSecondaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: ThemeConstants.spacingSmall),
            Text(
              'I\'m Andy, your AI voice assistant',
              style: TextStyle(
                fontSize: ThemeConstants.fontSizeMedium,
                color: ThemeConstants.textSecondaryColor,
              ),
            ),
            const SizedBox(height: ThemeConstants.spacingLarge),
            Container(
              padding: const EdgeInsets.all(ThemeConstants.spacingMedium),
              decoration: BoxDecoration(
                color: ThemeConstants.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(ThemeConstants.borderRadiusMedium),
              ),
              child: Column(
                children: [
                  Text(
                    '💡 How it works:',
                    style: TextStyle(
                      fontSize: ThemeConstants.fontSizeMedium,
                      color: ThemeConstants.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: ThemeConstants.spacingSmall),
                  Text(
                    '1. Tap mic to start\n2. Speak your message\n3. It auto-sends after you stop\n   (or tap again to stop early)',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: ThemeConstants.fontSizeSmall,
                      color: ThemeConstants.textSecondaryColor,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

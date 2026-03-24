import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/conversation.dart';
import '../entities/message.dart';

/// Repository interface for conversation operations
abstract class ConversationRepository {
  /// Get the current active conversation
  Future<Either<Failure, Conversation>> getCurrentConversation();

  /// Save a message to the current conversation
  Future<Either<Failure, Conversation>> saveMessage(Message message);

  /// Get all conversations (for MVP 2)
  Future<Either<Failure, List<Conversation>>> getAllConversations();

  /// Create a new conversation
  Future<Either<Failure, Conversation>> createConversation();

  /// Delete a conversation
  Future<Either<Failure, void>> deleteConversation(String conversationId);

  /// Clear all conversations
  Future<Either<Failure, void>> clearAllConversations();
}

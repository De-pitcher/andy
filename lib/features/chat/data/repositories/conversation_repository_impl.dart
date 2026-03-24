import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/conversation.dart';
import '../../domain/entities/message.dart';
import '../../domain/repositories/conversation_repository.dart';

/// In-memory implementation of ConversationRepository for MVP 1
/// Will be replaced with Hive implementation in MVP 2
class ConversationRepositoryImpl implements ConversationRepository {
  Conversation _currentConversation = Conversation.empty();
  final List<Conversation> _conversations = [];

  @override
  Future<Either<Failure, Conversation>> getCurrentConversation() async {
    try {
      Logger.debug('Getting current conversation', tag: 'ConversationRepo');
      return Right(_currentConversation);
    } catch (e) {
      Logger.error('Failed to get current conversation', error: e, tag: 'ConversationRepo');
      return Left(CacheFailure(message: 'Failed to load conversation'));
    }
  }

  @override
  Future<Either<Failure, Conversation>> saveMessage(Message message) async {
    try {
      Logger.debug('Saving message: ${message.isUser ? "User" : "AI"}', tag: 'ConversationRepo');
      _currentConversation = _currentConversation.addMessage(message);
      return Right(_currentConversation);
    } catch (e) {
      Logger.error('Failed to save message', error: e, tag: 'ConversationRepo');
      return Left(CacheFailure(message: 'Failed to save message'));
    }
  }

  @override
  Future<Either<Failure, List<Conversation>>> getAllConversations() async {
    try {
      Logger.debug('Getting all conversations', tag: 'ConversationRepo');
      return Right(List.from(_conversations));
    } catch (e) {
      Logger.error('Failed to get conversations', error: e, tag: 'ConversationRepo');
      return Left(CacheFailure(message: 'Failed to load conversations'));
    }
  }

  @override
  Future<Either<Failure, Conversation>> createConversation() async {
    try {
      Logger.info('Creating new conversation', tag: 'ConversationRepo');
      
      // Save current conversation if it has messages
      if (_currentConversation.messages.isNotEmpty) {
        _conversations.add(_currentConversation);
      }
      
      // Create new empty conversation
      _currentConversation = Conversation.empty();
      return Right(_currentConversation);
    } catch (e) {
      Logger.error('Failed to create conversation', error: e, tag: 'ConversationRepo');
      return Left(CacheFailure(message: 'Failed to create conversation'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteConversation(String conversationId) async {
    try {
      Logger.info('Deleting conversation: $conversationId', tag: 'ConversationRepo');
      _conversations.removeWhere((conv) => conv.id == conversationId);
      
      // If deleted conversation was current, create new one
      if (_currentConversation.id == conversationId) {
        _currentConversation = Conversation.empty();
      }
      
      return const Right(null);
    } catch (e) {
      Logger.error('Failed to delete conversation', error: e, tag: 'ConversationRepo');
      return Left(CacheFailure(message: 'Failed to delete conversation'));
    }
  }

  @override
  Future<Either<Failure, void>> clearAllConversations() async {
    try {
      Logger.info('Clearing all conversations', tag: 'ConversationRepo');
      _conversations.clear();
      _currentConversation = Conversation.empty();
      return const Right(null);
    } catch (e) {
      Logger.error('Failed to clear conversations', error: e, tag: 'ConversationRepo');
      return Left(CacheFailure(message: 'Failed to clear conversations'));
    }
  }
}

import 'package:equatable/equatable.dart';
import 'message.dart';

/// Represents a conversation with multiple messages
class Conversation extends Equatable {
  final String id;
  final List<Message> messages;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? title;

  const Conversation({
    required this.id,
    required this.messages,
    required this.createdAt,
    required this.updatedAt,
    this.title,
  });

  /// Create a new empty conversation
  factory Conversation.empty() {
    final now = DateTime.now();
    return Conversation(
      id: now.millisecondsSinceEpoch.toString(),
      messages: [],
      createdAt: now,
      updatedAt: now,
    );
  }

  /// Create a conversation with messages
  factory Conversation.withMessages(List<Message> messages) {
    final now = DateTime.now();
    return Conversation(
      id: now.millisecondsSinceEpoch.toString(),
      messages: messages,
      createdAt: now,
      updatedAt: now,
    );
  }

  /// Add a message to the conversation
  Conversation addMessage(Message message) {
    return copyWith(
      messages: [...messages, message],
      updatedAt: DateTime.now(),
    );
  }

  /// Get the last message
  Message? get lastMessage => messages.isEmpty ? null : messages.last;

  /// Get conversation title (first user message or generated title)
  String get conversationTitle {
    if (title != null) return title!;
    if (messages.isEmpty) return 'New Conversation';

    final firstUserMessage = messages.firstWhere(
      (m) => m.isUser,
      orElse: () => messages.first,
    );

    // Get first 50 characters as title
    final content = firstUserMessage.content;
    return content.length > 50 ? '${content.substring(0, 50)}...' : content;
  }

  /// Copy with changes
  Conversation copyWith({
    String? id,
    List<Message>? messages,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? title,
  }) {
    return Conversation(
      id: id ?? this.id,
      messages: messages ?? this.messages,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      title: title ?? this.title,
    );
  }

  @override
  List<Object?> get props => [id, messages, createdAt, updatedAt, title];

  @override
  String toString() => 'Conversation(id: $id, messageCount: ${messages.length}, title: $conversationTitle)';
}

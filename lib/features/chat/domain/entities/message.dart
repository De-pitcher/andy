import 'package:equatable/equatable.dart';

/// Represents a single message in a conversation
class Message extends Equatable {
  final String id;
  final String content;
  final bool isUser;
  final DateTime timestamp;

  const Message({
    required this.id,
    required this.content,
    required this.isUser,
    required this.timestamp,
  });

  /// Create a user message
  factory Message.user(String content) {
    return Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      isUser: true,
      timestamp: DateTime.now(),
    );
  }

  /// Create an AI message
  factory Message.ai(String content) {
    return Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      isUser: false,
      timestamp: DateTime.now(),
    );
  }

  /// Copy with changes
  Message copyWith({
    String? id,
    String? content,
    bool? isUser,
    DateTime? timestamp,
  }) {
    return Message(
      id: id ?? this.id,
      content: content ?? this.content,
      isUser: isUser ?? this.isUser,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  List<Object?> get props => [id, content, isUser, timestamp];

  @override
  String toString() => 'Message(id: $id, isUser: $isUser, content: ${content.substring(0, content.length > 50 ? 50 : content.length)}...)';
}

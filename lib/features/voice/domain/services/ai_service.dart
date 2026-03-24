import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';

/// Abstract interface for AI service (OpenAI, etc.)
abstract class AiService {
  /// Send a message and get AI response
  Future<Either<Failure, String>> sendMessage(
    String message, {
    List<Map<String, String>>? conversationHistory,
  });

  /// Send a message and get streaming response
  Stream<Either<Failure, String>> sendMessageStream(
    String message, {
    List<Map<String, String>>? conversationHistory,
  });

  /// Check if API is configured
  bool get isConfigured;
}

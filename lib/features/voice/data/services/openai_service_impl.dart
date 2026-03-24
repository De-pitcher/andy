import 'dart:async';
import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/services/ai_service.dart';

/// Implementation of AiService using OpenAI API
class OpenAiServiceImpl implements AiService {
  final http.Client _client;

  OpenAiServiceImpl({http.Client? client}) : _client = client ?? http.Client();

  @override
  bool get isConfigured => EnvConfig.isOpenAiConfigured;

  @override
  Future<Either<Failure, String>> sendMessage(
    String message, {
    List<Map<String, String>>? conversationHistory,
  }) async {
    try {
      if (!isConfigured) {
        throw ConfigurationException(
          message: 'OpenAI API key not configured. Please set OPENAI_API_KEY.',
        );
      }

      Logger.info('Sending message to OpenAI', tag: 'OpenAI');
      Logger.apiRequest('POST', ApiConstants.openAiChatEndpoint);

      final messages = _buildMessages(message, conversationHistory);
      final requestBody = {
        'model': ApiConstants.openAiModel,
        'messages': messages,
        'temperature': ApiConstants.temperature,
        'max_tokens': ApiConstants.maxTokens,
      };

      final response = await _client
          .post(
            Uri.parse('${ApiConstants.openAiBaseUrl}${ApiConstants.openAiChatEndpoint}'),
            headers: ApiConstants.getHeaders(EnvConfig.openAiApiKey),
            body: jsonEncode(requestBody),
          )
          .timeout(Duration(seconds: AppConstants.apiTimeout));

      Logger.apiResponse(response.statusCode, ApiConstants.openAiChatEndpoint);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['choices'][0]['message']['content'] as String;
        Logger.success('Received response from OpenAI', tag: 'OpenAI');
        return Right(content.trim());
      } else if (response.statusCode == 401) {
        throw ConfigurationException(
          message: 'Invalid OpenAI API key',
          code: '401',
        );
      } else if (response.statusCode == 429) {
        throw ServerException(
          message: 'Rate limit exceeded. Please try again later.',
          code: '429',
        );
      } else {
        final error = jsonDecode(response.body);
        throw ServerException(
          message: error['error']['message'] ?? 'Unknown error',
          code: response.statusCode.toString(),
        );
      }
    } on ConfigurationException catch (e) {
      Logger.error('Configuration error', error: e, tag: 'OpenAI');
      return Left(ConfigurationFailure(message: e.message, code: e.code));
    } on ServerException catch (e) {
      Logger.error('Server error', error: e, tag: 'OpenAI');
      return Left(ServerFailure(message: e.message, code: e.code));
    } on TimeoutException {
      Logger.error('Request timeout', tag: 'OpenAI');
      return const Left(TimeoutFailure());
    } on NetworkException catch (e) {
      Logger.error('Network error', error: e, tag: 'OpenAI');
      return const Left(NetworkFailure());
    } catch (e) {
      Logger.error('Unexpected error', error: e, tag: 'OpenAI');
      return Left(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Stream<Either<Failure, String>> sendMessageStream(
    String message, {
    List<Map<String, String>>? conversationHistory,
  }) async* {
    // Note: Streaming implementation requires Server-Sent Events (SSE)
    // For MVP 1, we'll use the non-streaming version and emit as a single chunk
    // Proper streaming will be implemented in MVP 3
    
    final result = await sendMessage(message, conversationHistory: conversationHistory);
    yield result;
  }

  /// Build messages array for API request
  List<Map<String, String>> _buildMessages(
    String message,
    List<Map<String, String>>? conversationHistory,
  ) {
    final messages = <Map<String, String>>[];

    // Add system message
    messages.add({
      'role': 'system',
      'content': 'You are Andy, a helpful and friendly AI voice assistant. '
          'Provide concise, clear, and conversational responses. '
          'Be helpful, friendly, and natural in your responses.',
    });

    // Add conversation history (limited to last N messages)
    if (conversationHistory != null && conversationHistory.isNotEmpty) {
      final limitedHistory = conversationHistory.length > AppConstants.maxConversationHistory
          ? conversationHistory.sublist(conversationHistory.length - AppConstants.maxConversationHistory)
          : conversationHistory;
      messages.addAll(limitedHistory);
    }

    // Add current user message
    messages.add({
      'role': 'user',
      'content': message,
    });

    return messages;
  }
}

/// API endpoints and configuration
class ApiConstants {
  // Private constructor
  ApiConstants._();

  // OpenAI Configuration
  static const String openAiBaseUrl = 'https://api.openai.com/v1';
  static const String openAiChatEndpoint = '/chat/completions';
  static const String openAiModel = 'gpt-4-turbo-preview';
  static const String openAiModelFallback = 'gpt-3.5-turbo';
  
  // Model Parameters
  static const double temperature = 0.7;
  static const int maxTokens = 150;
  static const double topP = 1.0;
  static const double frequencyPenalty = 0.0;
  static const double presencePenalty = 0.0;

  // Headers
  static Map<String, String> getHeaders(String apiKey) => {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $apiKey',
      };

  // Weather API (for future use)
  static const String weatherBaseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String weatherEndpoint = '/weather';

  // Google Search API (for future use)
  static const String googleSearchBaseUrl = 'https://www.googleapis.com/customsearch/v1';
}

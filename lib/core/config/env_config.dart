/// Environment configuration for API keys and settings
class EnvConfig {
  // Private constructor
  EnvConfig._();

  /// OpenAI API Key from environment variable
  /// Usage: flutter run --dart-define=OPENAI_API_KEY=your_key_here
  static const String openAiApiKey = String.fromEnvironment(
    'OPENAI_API_KEY',
    defaultValue: '',
  );

  /// OpenAI Base URL (can be overridden for testing)
  static const String openAiBaseUrl = String.fromEnvironment(
    'OPENAI_BASE_URL',
    defaultValue: 'https://api.openai.com/v1',
  );

  /// OpenAI Model (can be overridden)
  static const String openAiModel = String.fromEnvironment(
    'OPENAI_MODEL',
    defaultValue: 'gpt-4-turbo-preview',
  );

  /// Weather API Key (for MVP 3)
  static const String weatherApiKey = String.fromEnvironment(
    'WEATHER_API_KEY',
    defaultValue: '',
  );

  /// Google Search API Key (for MVP 3)
  static const String googleSearchApiKey = String.fromEnvironment(
    'GOOGLE_SEARCH_API_KEY',
    defaultValue: '',
  );

  /// Google Search Engine ID (for MVP 3)
  static const String googleSearchEngineId = String.fromEnvironment(
    'GOOGLE_SEARCH_ENGINE_ID',
    defaultValue: '',
  );

  /// Porcupine Wake Word Access Key (for MVP 5)
  static const String porcupineAccessKey = String.fromEnvironment(
    'PORCUPINE_ACCESS_KEY',
    defaultValue: '',
  );

  // Validation helpers
  static bool get isOpenAiConfigured => openAiApiKey.isNotEmpty;
  static bool get isWeatherConfigured => weatherApiKey.isNotEmpty;
  static bool get isSearchConfigured =>
      googleSearchApiKey.isNotEmpty && googleSearchEngineId.isNotEmpty;
  static bool get isPorcupineConfigured => porcupineAccessKey.isNotEmpty;

  /// Get configuration status for debugging
  static Map<String, bool> get configStatus => {
        'openai': isOpenAiConfigured,
        'weather': isWeatherConfigured,
        'search': isSearchConfigured,
        'porcupine': isPorcupineConfigured,
      };
}

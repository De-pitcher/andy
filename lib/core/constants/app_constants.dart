/// Application-wide constants
class AppConstants {
  // Private constructor to prevent instantiation
  AppConstants._();

  // App Information
  static const String appName = 'Andy';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Your personal AI voice assistant';

  // API Configuration
  static const int apiTimeout = 30; // seconds
  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 2);

  // Voice Configuration
  static const String defaultLocale = 'en-US';
  static const double defaultSpeechRate = 0.5;
  static const double defaultVoicePitch = 1.0;
  static const double defaultVoiceVolume = 1.0;

  // UI Configuration
  static const int maxMessagesInView = 100;
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const  Duration longPressDuration = Duration(milliseconds: 500);

  // Chat Configuration
  static const int maxConversationHistory = 10; // messages to send to API
  static const int maxMessageLength = 1000; // characters
  
  // Audio Configuration
  static const Duration maxRecordingDuration = Duration(seconds: 60);
  static const Duration silenceTimeout = Duration(seconds: 2);
}

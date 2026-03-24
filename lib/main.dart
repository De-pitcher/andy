import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';
import 'core/config/env_config.dart';
import 'core/utils/logger.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Log app startup
  Logger.info('Andy voice assistant starting...', tag: 'Main');
  
  // Check API configuration
  if (!EnvConfig.isOpenAiConfigured) {
    Logger.warning(
      'OpenAI API key not configured. Please set OPENAI_API_KEY environment variable.',
      tag: 'Main',
    );
    Logger.info(
      'Run: flutter run --dart-define=OPENAI_API_KEY=your_key_here',
      tag: 'Main',
    );
  } else {
    Logger.success('OpenAI API configured', tag: 'Main');
  }

  // Run the app with Riverpod
  runApp(
    const ProviderScope(
      child: AndyApp(),
    ),
  );
}

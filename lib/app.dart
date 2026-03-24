import 'package:flutter/material.dart';
import 'core/constants/theme_constants.dart';
import 'core/constants/app_constants.dart';
import 'features/chat/presentation/screens/chat_screen.dart';

/// Root application widget
class AndyApp extends StatelessWidget {
  const AndyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeConstants.lightTheme,
      home: const ChatScreen(),
    );
  }
}

import 'package:flutter/material.dart';
import '../../core/constants/theme_constants.dart';

/// A customizable loading indicator widget
class LoadingIndicator extends StatelessWidget {
  final Color? color;
  final double size;
  final double strokeWidth;
  final String? message;

  const LoadingIndicator({
    super.key,
    this.color,
    this.size = 40.0,
    this.strokeWidth = 4.0,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              strokeWidth: strokeWidth,
              valueColor: AlwaysStoppedAnimation<Color>(
                color ?? ThemeConstants.primaryColor,
              ),
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: ThemeConstants.spacingMedium),
            Text(
              message!,
              style: TextStyle(
                color: ThemeConstants.textSecondaryColor,
                fontSize: ThemeConstants.fontSizeMedium,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

/// A full-screen loading overlay
class LoadingOverlay extends StatelessWidget {
  final String? message;

  const LoadingOverlay({
    super.key,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black54,
      child: LoadingIndicator(
        color: Colors.white,
        message: message,
      ),
    );
  }
}

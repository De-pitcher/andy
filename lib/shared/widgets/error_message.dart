import 'package:flutter/material.dart';
import '../../core/constants/theme_constants.dart';

/// A widget to display error messages
class ErrorMessage extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final IconData icon;

  const ErrorMessage({
    super.key,
    required this.message,
    this.onRetry,
    this.icon = Icons.error_outline,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(ThemeConstants.spacingLarge),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: ThemeConstants.iconSizeXLarge * 1.5,
              color: ThemeConstants.errorColor,
            ),
            const SizedBox(height: ThemeConstants.spacingMedium),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: ThemeConstants.fontSizeMedium,
                color: ThemeConstants.textSecondaryColor,
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: ThemeConstants.spacingLarge),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ThemeConstants.primaryColor,
                  foregroundColor: ThemeConstants.textOnPrimary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: ThemeConstants.spacingLarge,
                    vertical: ThemeConstants.spacingMedium,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A compact error widget for inline display
class InlineErrorMessage extends StatelessWidget {
  final String message;
  final VoidCallback? onDismiss;

  const InlineErrorMessage({
    super.key,
    required this.message,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(ThemeConstants.spacingSmall),
      padding: const EdgeInsets.all(ThemeConstants.spacingMedium),
      decoration: BoxDecoration(
        color: ThemeConstants.errorColor.withOpacity(0.1),
        border: Border.all(
          color: ThemeConstants.errorColor,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(ThemeConstants.borderRadiusSmall),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.error_outline,
            color: ThemeConstants.errorColor,
            size: ThemeConstants.iconSizeMedium,
          ),
          const SizedBox(width: ThemeConstants.spacingSmall),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: ThemeConstants.errorColor,
                fontSize: ThemeConstants.fontSizeSmall,
              ),
            ),
          ),
          if (onDismiss != null)
            IconButton(
              icon: const Icon(Icons.close, size: ThemeConstants.iconSizeSmall),
              color: ThemeConstants.errorColor,
              onPressed: onDismiss,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
        ],
      ),
    );
  }
}

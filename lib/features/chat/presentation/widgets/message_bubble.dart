import 'package:flutter/material.dart';
import '../../../../core/constants/theme_constants.dart';
import '../../domain/entities/message.dart';
import 'package:intl/intl.dart';

/// Widget to display a message bubble
class MessageBubble extends StatelessWidget {
  final Message message;

  const MessageBubble({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;
    final timeFormat = DateFormat('HH:mm');

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(
          vertical: ThemeConstants.spacingSmall,
          horizontal: ThemeConstants.spacingMedium,
        ),
        padding: const EdgeInsets.symmetric(
          vertical: ThemeConstants.spacingMedium,
          horizontal: ThemeConstants.spacingMedium,
        ),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isUser
              ? ThemeConstants.userBubbleColor
              : ThemeConstants.aiBubbleColor,
          borderRadius: BorderRadius.circular(ThemeConstants.borderRadiusMedium),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.content,
              style: TextStyle(
                color: isUser
                    ? ThemeConstants.userTextColor
                    : ThemeConstants.aiTextColor,
                fontSize: ThemeConstants.fontSizeMedium,
              ),
            ),
            const SizedBox(height: ThemeConstants.spacingXSmall),
            Text(
              timeFormat.format(message.timestamp),
              style: TextStyle(
                color: (isUser
                        ? ThemeConstants.userTextColor
                        : ThemeConstants.aiTextColor)
                    .withOpacity(0.7),
                fontSize: ThemeConstants.fontSizeSmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

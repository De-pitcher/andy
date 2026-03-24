import 'package:flutter/material.dart';
import '../../../../core/constants/theme_constants.dart';

/// Microphone button widget for voice input
class MicrophoneButton extends StatelessWidget {
  final bool isListening;
  final bool isEnabled;
  final VoidCallback onPressed;
  final VoidCallback? onLongPress;

  const MicrophoneButton({
    super.key,
    required this.isListening,
    required this.onPressed,
    this.isEnabled = true,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.large(
      onPressed: isEnabled ? onPressed : null,
      backgroundColor: isListening
          ? ThemeConstants.micButtonActiveColor
          : (isEnabled
              ? ThemeConstants.micButtonColor
              : ThemeConstants.micButtonDisabledColor),
      elevation: isListening ? 8.0 : 4.0,
      child: AnimatedContainer(
        duration: ThemeConstants.mediumAnimation,
        child: Icon(
          isListening ? Icons.mic : Icons.mic_none,
          size: ThemeConstants.iconSizeXLarge,
          color: ThemeConstants.textOnPrimary,
        ),
      ),
    );
  }
}

/// Animated microphone button with pulse effect
class AnimatedMicrophoneButton extends StatefulWidget {
  final bool isListening;
  final bool isEnabled;
  final VoidCallback onPressed;

  const AnimatedMicrophoneButton({
    super.key,
    required this.isListening,
    required this.onPressed,
    this.isEnabled = true,
  });

  @override
  State<AnimatedMicrophoneButton> createState() => _AnimatedMicrophoneButtonState();
}

class _AnimatedMicrophoneButtonState extends State<AnimatedMicrophoneButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    if (widget.isListening) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(AnimatedMicrophoneButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isListening && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!widget.isListening && _controller.isAnimating) {
      _controller.stop();
      _controller.reset();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: widget.isListening ? _scaleAnimation.value : 1.0,
          child: MicrophoneButton(
            isListening: widget.isListening,
            isEnabled: widget.isEnabled,
            onPressed: widget.onPressed,
          ),
        );
      },
    );
  }
}

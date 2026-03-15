import 'package:flutter/material.dart';

class MicButton extends StatelessWidget {
  final bool isListening;
  final bool isProcessing;
  final VoidCallback onPressed;

  const MicButton({
    super.key,
    required this.isListening,
    required this.isProcessing,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.large(
      onPressed: isProcessing ? null : onPressed,
      backgroundColor: isListening ? Colors.red : Colors.deepPurple,
      child: isProcessing
          ? const CircularProgressIndicator(color: Colors.white)
          : Icon(isListening ? Icons.stop : Icons.mic, size: 36),
    );
  }
}
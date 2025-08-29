import 'package:flutter/material.dart';

class FullscreenButton extends StatelessWidget {
  final bool isFullScreen;
  final VoidCallback onToggle;

  const FullscreenButton({
    super.key,
    required this.isFullScreen,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 10,
      bottom: 100,
      child: FloatingActionButton(
        backgroundColor: Colors.white.withOpacity(0.9),
        shape: const CircleBorder(),
        onPressed: onToggle,
        child: Icon(
          isFullScreen ? Icons.fullscreen_exit : Icons.fullscreen,
          color: Colors.black87,
          size: 30,
        ),
      ),
    );
  }
}

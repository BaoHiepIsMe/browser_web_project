import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ZoomControls extends StatelessWidget {
  final double zoomLevel;
  final Function(double) onZoomChanged;
  final VoidCallback onZoomOut;
  final VoidCallback onZoomIn;

  const ZoomControls({
    super.key,
    required this.zoomLevel,
    required this.onZoomChanged,
    required this.onZoomOut,
    required this.onZoomIn,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 1,
      right: 1,
      bottom: 0,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(
          color: Color.fromRGBO(242, 241, 247, 1),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 4),
          ],
        ),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(
                Icons.zoom_out,
                color: CupertinoColors.activeBlue,
              ),
              onPressed: onZoomOut,
            ),
            Expanded(
              child: Slider(
                activeColor: CupertinoColors.activeBlue,
                inactiveColor: CupertinoColors.activeBlue,
                thumbColor: CupertinoColors.white,
                value: zoomLevel,
                min: 0.50,
                max: 1.0,
                onChanged: onZoomChanged,
              ),
            ),
            IconButton(
              icon: const Icon(
                Icons.zoom_in,
                color: CupertinoColors.activeBlue,
              ),
              onPressed: onZoomIn,
            ),
          ],
        ),
      ),
    );
  }
}
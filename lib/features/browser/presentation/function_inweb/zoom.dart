import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class ZoomControls extends StatelessWidget {
  final double zoomLevel;
  final Function(double) onChanged;
  final InAppWebViewController? controller;

  const ZoomControls({
    super.key,
    required this.zoomLevel,
    required this.onChanged,
    required this.controller,
  });

  void _zoomWeb(double zoom) {
    controller?.evaluateJavascript(
      source: "document.body.style.zoom = '$zoom'",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 1,
      right: 1,
      bottom: 0,
      child: Row(
        children: [
          const Icon(Icons.zoom_out),
          Expanded(
            child: Slider(
              value: zoomLevel,
              min: 0.5,
              max: 3.0,
              onChanged: (val) {
                onChanged(val);
                _zoomWeb(val);
              },
            ),
          ),
          const Icon(Icons.zoom_in),
        ],
      ),
    );
  }
}

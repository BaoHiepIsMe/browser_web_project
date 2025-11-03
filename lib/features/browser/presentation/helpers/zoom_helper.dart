import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class ZoomHelper {
  static const double minZoom = 0.5;
  static const double maxZoom = 3.0;
  static const double defaultZoom = 1.0;
  static const double zoomStep = 0.1;

  /// Apply zoom level to WebView
  static void applyZoom(
    InAppWebViewController? controller,
    double zoomLevel,
  ) {
    if (controller == null) return;

    controller.evaluateJavascript(
      source: "document.body.style.zoom = '$zoomLevel'",
    );
    // debugPrint("🔍 Zoom level set to: ${zoomLevel.toStringAsFixed(2)}x");
  }

  /// Zoom in
  static double zoomIn(double currentZoom) {
    final newZoom = (currentZoom + zoomStep).clamp(minZoom, maxZoom);
    // debugPrint("➕ Zoom in: ${currentZoom.toStringAsFixed(2)}x → ${newZoom.toStringAsFixed(2)}x");
    return newZoom;
  }

  /// Zoom out
  static double zoomOut(double currentZoom) {
    final newZoom = (currentZoom - zoomStep).clamp(minZoom, maxZoom);
    // debugPrint("➖ Zoom out: ${currentZoom.toStringAsFixed(2)}x → ${newZoom.toStringAsFixed(2)}x");
    return newZoom;
  }

  /// Validate zoom level
  static double validateZoom(double zoomLevel) {
    return zoomLevel.clamp(minZoom, maxZoom);
  }

  /// Reset to default zoom
  static double resetZoom() {
    // debugPrint("🔄 Reset zoom to default: ${defaultZoom}x");
    return defaultZoom;
  }
}

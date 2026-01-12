import 'dart:io' show Platform;

import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/device_selector.dart';

class WebViewHelper {
  /// Apply mobile user agent and viewport settings
  static void applyMobileSettings(
    InAppWebViewController? controller,
    double zoomLevel,
  ) {
    final mobileUserAgent = Platform.isAndroid
        ? "Mozilla/5.0 (Linux; Android 14; SM-S918B Build/UP1A.231005.007) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/133.0.6943.60 Mobile Safari/537.36"
        : "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1";

    controller?.setSettings(
      settings: InAppWebViewSettings(
        userAgent: mobileUserAgent,
      ),
    );

    controller?.evaluateJavascript(
      source: """
        var viewport = document.querySelector('meta[name=viewport]');
        if (viewport) {
          viewport.setAttribute('content', 'width=device-width, initial-scale=1.0, user-scalable=yes');
        } else {
          var meta = document.createElement('meta');
          meta.name = 'viewport';
          meta.content = 'width=400, initial-scale=$zoomLevel, user-scalable=yes';
          document.getElementsByTagName('head')[0].appendChild(meta);
        }
        
        document.body.style.maxWidth = '';
        document.body.style.margin = '';
        document.body.style.width = '';
        document.body.style.zoom = '1.0';
      """,
    );
    // debugPrint("📱 Applied Mobile settings with zoom: ${zoomLevel}x");
  }

  /// Apply desktop user agent and viewport settings
  static void applyDesktopSettings(
    InAppWebViewController? controller,
    double zoomLevel,
  ) {
    controller?.setSettings(
      settings: InAppWebViewSettings(
        userAgent:
            "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36",
      ),
    );

    controller?.evaluateJavascript(
      source: """
        var viewport = document.querySelector('meta[name=viewport]');
        if (viewport) {
          viewport.setAttribute('content', 'width=1024, initial-scale=$zoomLevel, user-scalable=yes');
        } else {
          var meta = document.createElement('meta');
          meta.name = 'viewport';
          meta.content = 'width=device-width, initial-scale=$zoomLevel, user-scalable=yes';
          document.getElementsByTagName('head')[0].appendChild(meta);
        }
        
        document.body.style.maxWidth = 'none';
        document.body.style.margin = 'unset';
        document.body.style.width = 'auto';
      """,
    );
    // debugPrint("💻 Applied Desktop settings with zoom: ${zoomLevel}x");
  }

  /// Apply zoom to webview
  static void applyZoom(
    InAppWebViewController? controller,
    double zoomLevel,
  ) {
    controller?.evaluateJavascript(
      source: "document.body.style.zoom = '$zoomLevel'",
    );
  }

  /// Switch between device types
  static Future<void> applyDeviceSettings(
    InAppWebViewController? controller,
    DeviceType deviceType,
    double zoomLevel,
  ) async {
    if (controller == null) return;

    switch (deviceType) {
      case DeviceType.mobile:
        applyMobileSettings(controller, zoomLevel);
        break;
      case DeviceType.desktop:
        applyDesktopSettings(controller, zoomLevel);
        break;
    }

    // Reload to apply settings
    await controller.reload();
    // debugPrint("🔄 Applied ${deviceType.name} settings and reloaded WebView");
  }
}

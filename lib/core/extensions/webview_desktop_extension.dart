import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import '../services/desktop_website_service.dart';

/// Extension để áp dụng desktop mode settings cho WebView
extension WebViewDesktopExtension on InAppWebViewController {
  /// Apply desktop mode settings based on user preference
  Future<void> applyDesktopModeIfEnabled() async {
    final shouldUseDesktop = await DesktopWebsiteService.getRequestDesktopWebsite();
    
    if (shouldUseDesktop) {
      await applyDesktopMode();
    } else {
      await applyMobileMode();
    }
  }

  /// Apply desktop user agent and viewport
  Future<void> applyDesktopMode() async {
    await setSettings(settings: InAppWebViewSettings(
      userAgent: "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36",
    ));
    
    await evaluateJavascript(
      source: """
        var viewport = document.querySelector('meta[name=viewport]');
        if (viewport) {
          viewport.setAttribute('content', 'width=1024, initial-scale=1.0, user-scalable=yes');
        } else {
          var meta = document.createElement('meta');
          meta.name = 'viewport';
          meta.content = 'width=1024, initial-scale=1.0, user-scalable=yes';
          document.getElementsByTagName('head')[0].appendChild(meta);
        }
        
        document.body.style.maxWidth = 'none';
        document.body.style.margin = 'unset';
        document.body.style.width = 'auto';
      """,
    );
  }

  /// Apply mobile user agent and viewport
  Future<void> applyMobileMode() async {
    await setSettings(settings: InAppWebViewSettings(
      userAgent: "Mozilla/5.0 (iPhone; CPU iPhone OS 14_7_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/14.1.2 Mobile/15E148 Safari/604.1",
    ));
    
    await evaluateJavascript(
      source: """
        var viewport = document.querySelector('meta[name=viewport]');
        if (viewport) {
          viewport.setAttribute('content', 'width=device-width, initial-scale=1.0, user-scalable=yes');
        } else {
          var meta = document.createElement('meta');
          meta.name = 'viewport';
          meta.content = 'width=device-width, initial-scale=1.0, user-scalable=yes';
          document.getElementsByTagName('head')[0].appendChild(meta);
        }
        
        document.body.style.maxWidth = '';
        document.body.style.margin = '';
        document.body.style.width = '';
        document.body.style.zoom = '1.0';
      """,
    );
  }
}
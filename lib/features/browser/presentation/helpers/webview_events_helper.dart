import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:browser_web_project/features/download/di/download_dependency_injection.dart';
import 'package:browser_web_project/features/download/integration/browser_download_integration.dart';
import 'package:browser_web_project/features/browser/services/popup_settings_service.dart';

/// Helper class for handling WebView events (downloads, context menus, windows)
class WebViewEventsHelper {
  /// Handle window creation (pop-ups, new tabs)
  static Future<bool> handleCreateWindow({
    required InAppWebViewController controller,
    required CreateWindowAction createWindowRequest,
    required BuildContext context,
  }) async {
    try {
      // Check popup settings first
      final allowPopups = await PopupSettingsService.instance.getAllowPopups();
      
      final uri = createWindowRequest.request.url;
      if (uri != null) {
        final url = uri.toString();
        
        // Block popups if setting is disabled (except for downloads)
        if (!allowPopups && !DownloadDependencyInjection.webViewInterceptor.shouldInterceptNavigation(url)) {
          debugPrint('🚫 Popup blocked by settings: $url');
          
          // Show notification to user
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('🚫 Popup blocked'),
                duration: Duration(seconds: 2),
              ),
            );
          }
          
          return false; // Block the popup
        }
        
        // Check if URL should trigger a download
        if (DownloadDependencyInjection.webViewInterceptor.shouldInterceptNavigation(url)) {
          String? fileName;
          
          try {
            fileName = await DownloadDependencyInjection.webViewInterceptor
                .getFilenameFromContentDisposition(url);
          } catch (_) {}
          
          fileName ??= DownloadDependencyInjection.webViewInterceptor.getSuggestedFileName(url);
          fileName ??= "download_${DateTime.now().millisecondsSinceEpoch}";
          
          await BrowserDownloadIntegration.handleDownloadWithContext(
            context,
            url,
            fileName,
          );
        } else {
          // Load URL in current webview
          await controller.loadUrl(urlRequest: URLRequest(url: WebUri(url)));
        }
      }
      return true;
    } catch (e) {
      debugPrint('❌ onCreateWindow error: $e');
      return false;
    }
  }

  /// Handle download start event
  static Future<void> handleDownloadStart({
    required DownloadStartRequest request,
    required BuildContext context,
  }) async {
    try {
      final url = request.url.toString();
      String? fileName = request.suggestedFilename;
      
      // Try to get filename from Content-Disposition header
      fileName ??= await DownloadDependencyInjection.webViewInterceptor
          .getFilenameFromContentDisposition(url);
      
      // Try to get filename from URL
      fileName ??= DownloadDependencyInjection.webViewInterceptor.getSuggestedFileName(url);
      
      // Fallback to timestamp-based filename
      fileName ??= "download_${DateTime.now().millisecondsSinceEpoch}";
      
      await BrowserDownloadIntegration.handleDownloadWithContext(
        context,
        url,
        fileName,
      );
    } catch (e) {
      debugPrint('❌ onDownloadStartRequest error: $e');
    }
  }

  /// Handle context menu creation (long press on images, links, etc.)
  static Future<void> handleCreateContextMenu({
    required InAppWebViewHitTestResult hitTestResult,
    required Function(String imageSrc) onImageDownload,
  }) async {
    // Check if long-pressed element is an image
    if (hitTestResult.type == InAppWebViewHitTestResultType.IMAGE_TYPE ||
        hitTestResult.type == InAppWebViewHitTestResultType.SRC_IMAGE_ANCHOR_TYPE) {
      final src = hitTestResult.extra ?? "";
      if (src.isNotEmpty) {
        onImageDownload(src);
      }
    }
  }
}

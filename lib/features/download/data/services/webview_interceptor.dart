import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:browser_web_project/features/download/data/services/download_manager.dart';

class WebViewDownloadInterceptor {
  final DownloadManager _downloadManager;

  WebViewDownloadInterceptor(this._downloadManager);

  /// Set up download interceptor for InAppWebView
  void setupDownloadInterceptor(InAppWebViewController controller) {
    controller.addJavaScriptHandler(
      handlerName: 'downloadHandler',
      callback: (args) {
        if (args.isNotEmpty) {
          final url = args[0] as String;
          final fileName = args.length > 1 ? args[1] as String : null;
          _handleDownloadRequest(url, fileName);  
        }
      },
    );

    // Inject JavaScript to detect download links
    controller.evaluateJavascript(source: _getDownloadDetectionScript());
  }

  /// Handle download request from web view
  void _handleDownloadRequest(String url, String? fileName) {
    if (_downloadManager.isDownloadableUrl(url)) {
      // This will be handled by the browser when the context is available
      debugPrint('Download detected: $url');
    }
  }

  /// Get JavaScript code to detect download links
  String _getDownloadDetectionScript() {
    return '''
      (function() {
        // Function to handle download links
        function handleDownloadLink(url, fileName) {
          if (window.flutter_inappwebview) {
            window.flutter_inappwebview.callHandler('downloadHandler', url, fileName);
          }
        }

        // Override window.open to catch download popups
        const originalWindowOpen = window.open;
        window.open = function(url, target, features) {
          const downloadExtensions = ['.pdf', '.doc', '.docx', '.xls', '.xlsx', '.ppt', '.pptx', '.zip', '.rar', '.7z', '.tar', '.gz', '.mp3', '.mp4', '.avi', '.mkv', '.mov', '.wmv', '.jpg', '.jpeg', '.png', '.gif', '.bmp', '.svg', '.txt', '.rtf', '.csv', '.json', '.xml', '.apk', '.ipa', '.exe', '.msi', '.dmg'];
          if (url && downloadExtensions.some(ext => url.toLowerCase().endsWith(ext))) {
            handleDownloadLink(url);
            return null;
          }
          return originalWindowOpen.call(this, url, target, features);
        };

        // Intercept clicks on download links
        document.addEventListener('click', function(e) {
          const target = e.target.closest('a');
          if (target && target.href) {
            const url = target.href;
            const fileName = target.download || target.textContent.trim();
            
            const downloadExtensions = ['.pdf', '.doc', '.docx', '.xls', '.xlsx', '.ppt', '.pptx', '.zip', '.rar', '.7z', '.tar', '.gz', '.mp3', '.mp4', '.avi', '.mkv', '.mov', '.wmv', '.jpg', '.jpeg', '.png', '.gif', '.bmp', '.svg', '.txt', '.rtf', '.csv', '.json', '.xml', '.apk', '.ipa', '.exe', '.msi', '.dmg'];
            if (downloadExtensions.some(ext => url.toLowerCase().endsWith(ext)) ||
                url.includes('download') ||
                url.includes('attachment') ||
                target.hasAttribute('download')) {
              
              e.preventDefault();
              e.stopPropagation();
              handleDownloadLink(url, fileName);
            }
          }
        }, true);

        // Intercept form submissions for file downloads
        document.addEventListener('submit', function(e) {
          const form = e.target;
          const downloadExtensions = ['.pdf', '.doc', '.docx', '.xls', '.xlsx', '.ppt', '.pptx', '.zip', '.rar', '.7z', '.tar', '.gz', '.mp3', '.mp4', '.avi', '.mkv', '.mov', '.wmv', '.jpg', '.jpeg', '.png', '.gif', '.bmp', '.svg', '.txt', '.rtf', '.csv', '.json', '.xml', '.apk', '.ipa', '.exe', '.msi', '.dmg'];
          if (form.action && downloadExtensions.some(ext => form.action.toLowerCase().endsWith(ext))) {
            e.preventDefault();
            e.stopPropagation();
            handleDownloadLink(form.action);
          }
        }, true);

        console.log('Download interceptor initialized');
      })();
    ''';
  }

  /// Handle navigation to download URLs
  bool shouldInterceptNavigation(String url) {
    return _downloadManager.isDownloadableUrl(url);
  }

  /// Get suggested filename from URL
  String? getSuggestedFileName(String url) {
    try {
      final uri = Uri.parse(url);
      final pathSegments = uri.pathSegments;
      if (pathSegments.isNotEmpty) {
        final lastSegment = pathSegments.last;
        if (lastSegment.contains('.')) {
          return lastSegment;
        }
      }
      
      // Check query parameters for filename
      final queryParams = uri.queryParameters;
      if (queryParams.containsKey('filename')) {
        return queryParams['filename']!;
      }
      
      return null;
    } catch (e) {
      return null;
    }
  }
}

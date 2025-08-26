import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:browser_web_project/features/download/di/download_dependency_injection.dart';

class BrowserDownloadIntegration {
  static Future<void> setupDownloadHandling(InAppWebViewController controller) async {
    try {
      // Initialize download dependencies
      await DownloadDependencyInjection.initialize();
      
      // Get the webview interceptor
      final interceptor = DownloadDependencyInjection.webViewInterceptor;
      
      // Set up download interceptor
      interceptor.setupDownloadInterceptor(controller);
      
      // Set up navigation interceptor using shouldOverrideUrlLoading
      // This will be handled in the InAppWebView widget configuration
      
      // Set up JavaScript handler for download links
      controller.addJavaScriptHandler(
        handlerName: 'downloadHandler',
        callback: (args) async {
          if (args.isNotEmpty) {
            final url = args[0] as String;
            final fileName = args.length > 1 ? args[1] as String : null;
            
            await _handleDownloadRequest(url, fileName);
          }
        },
      );
      
    } catch (e) {
      debugPrint('Failed to setup download handling: $e');
    }
  }

  /// Handle download request from browser
  static Future<void> _handleDownloadRequest(String url, String? fileName) async {
    try {
      // Get the download manager
      final downloadManager = DownloadDependencyInjection.downloadManager;
      
      // Show download dialog
      await downloadManager.handleDownloadRequest(
        context: _getCurrentContext(),
        url: url,
        fileName: fileName,
      );
    } catch (e) {
      debugPrint('Failed to handle download request: $e');
    }
  }

  /// Get current build context (this would need to be passed from the widget)
  static BuildContext _getCurrentContext() {
    // In a real implementation, you would pass the BuildContext
    // from the widget that sets up the browser
    throw UnimplementedError('BuildContext needs to be passed from the widget');
  }

  /// Alternative method that takes BuildContext as parameter
  static Future<bool> handleDownloadWithContext(
    BuildContext context,
    String url,
    String? fileName,
  ) async {
    try {
      final downloadManager = DownloadDependencyInjection.downloadManager;
      
      final result = await downloadManager.handleDownloadRequest(
        context: context,
        url: url,
        fileName: fileName,
      );
      if(result){
        return true;
      } else {
        return false;
      }
    } catch (e) {
      debugPrint('Failed to handle download request: $e');
      if (e.toString().contains("cancel")) {
        return false; 
      }
      rethrow;
    }
    
  }
}

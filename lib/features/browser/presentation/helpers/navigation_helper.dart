import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class NavigationHelper {
  /// Navigate to URL with WebView controller
  static void navigateToUrl(
    InAppWebViewController? controller,
    String url,
  ) {
    if (controller == null || url.isEmpty) return;

    controller.loadUrl(
      urlRequest: URLRequest(url: WebUri(url)),
    );
    // debugPrint("🌐 Navigating to: $url");
  }

  /// Go back in history
  static Future<bool> goBack(InAppWebViewController? controller) async {
    if (controller == null) return false;

    final canGoBack = await controller.canGoBack();
    if (canGoBack) {
      await controller.goBack();
      return true;
    }
    return false;
  }

  /// Go forward in history
  static Future<bool> goForward(InAppWebViewController? controller) async {
    if (controller == null) return false;

    final canGoForward = await controller.canGoForward();
    if (canGoForward) {
      await controller.goForward();
      return true;
    }
    return false;
  }

  /// Reload current page
  static void reload(InAppWebViewController? controller) {
    controller?.reload();
  }

  /// Stop loading
  static void stopLoading(InAppWebViewController? controller) {
    controller?.stopLoading();
  }

  /// Get current URL
  static Future<String?> getCurrentUrl(
    InAppWebViewController? controller,
  ) async {
    if (controller == null) return null;
    final url = await controller.getUrl();
    return url?.toString();
  }

  /// Get current title
  static Future<String?> getCurrentTitle(
    InAppWebViewController? controller,
  ) async {
    if (controller == null) return null;
    return await controller.getTitle();
  }

  /// Check if can go back
  static Future<bool> canGoBack(InAppWebViewController? controller) async {
    if (controller == null) return false;
    return await controller.canGoBack();
  }

  /// Check if can go forward
  static Future<bool> canGoForward(InAppWebViewController? controller) async {
    if (controller == null) return false;
    return await controller.canGoForward();
  }

  /// Take screenshot
  static Future<Uint8List?> takeScreenshot(
    InAppWebViewController? controller,
  ) async {
    if (controller == null) return null;
    try {
      return await controller.takeScreenshot();
    } catch (e) {
      debugPrint("Error taking screenshot: $e");
      return null;
    }
  }
}

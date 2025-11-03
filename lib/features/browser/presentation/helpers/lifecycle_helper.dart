import 'package:flutter/material.dart';
import 'package:browser_web_project/features/container_tab/presentation/cubits/tab_cubit.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

/// Helper class for managing app lifecycle, state restoration, and language changes
class LifecycleHelper {
  /// Restore saved state for current tab
  static Future<Map<String, dynamic>> restoreSavedState({
    required TabCubit tabCubit,
    required String defaultUrl,
  }) async {
    try {
      final isPinned = await tabCubit.loadPinnedMode();

      if (isPinned) {
        // Only restore if pinned = true
        final int? savedTabId = await tabCubit.loadSavedTabId();

        if (savedTabId != null) {
          final String? savedUrl = await tabCubit.loadUrl(savedTabId);

          if (savedUrl != null && savedUrl.isNotEmpty) {
            // debugPrint("📦 Restored tab #$savedTabId → URL = $savedUrl");
            return {
              'url': savedUrl,
              'isRestored': true,
            };
          }
        }
      }

      // Load default URL
      return {
        'url': defaultUrl,
        'isRestored': true,
      };
    } catch (e) {
      debugPrint("⚠ Error restoring tabs: $e");
      return {
        'url': defaultUrl,
        'isRestored': true,
      };
    }
  }

  /// Handle tab saving on app exit
  static Future<void> handleTabSavingOnExit(TabCubit tabCubit) async {
    try {
      final isPinned = await tabCubit.loadPinnedMode();
      
      // debugPrint("🔍 isPinned value: $isPinned");

      if (!isPinned) {
        // Delete all saved tabs
        await tabCubit.closeAllTabs();
        // debugPrint("🗑️ Cleared all tabs on app exit because pinned = false");
      } else {
        // debugPrint("💾 Keeping tabs for next launch because pinned = true");
      }
    } catch (e) {
      debugPrint('❌ Error in handleTabSavingOnExit: $e');
    }
  }

  /// Handle language changes and reload page
  static Future<void> handleLanguageChange({
    required InAppWebViewController? webViewController,
    required BuildContext context,
    required String newLanguageCode,
  }) async {
    if (webViewController == null) {
      debugPrint("❌ Cannot change language: WebViewController is null");
      return;
    }

    // debugPrint("🌐🌐🌐 LANGUAGE CHANGE DETECTED 🌐🌐🌐");
    // debugPrint("🌐 New Language: $newLanguageCode");
    
    // Get Accept-Language header based on new language
    String acceptLanguage;
    switch (newLanguageCode) {
      case 'vi':
        acceptLanguage = 'vi-VN,vi;q=0.9,en-US;q=0.8,en;q=0.7';
        break;
      case 'en':
      default:
        acceptLanguage = 'en-US,en;q=0.9,vi-VN;q=0.8,vi;q=0.7';
    }
    
    // Update navigator language with JavaScript
    await webViewController.evaluateJavascript(source: """
      (function() {
        Object.defineProperty(navigator, 'language', {
          get: function() { return '$newLanguageCode'; }
        });
        Object.defineProperty(navigator, 'languages', {
          get: function() { return ['$newLanguageCode']; }
        });
      })();
    """);
    
    // Get current URL
    final currentUrl = await webViewController.getUrl();
    // debugPrint("🌐 Current URL: $currentUrl");
    
    // Reload the page with new language headers
    if (currentUrl != null) {
      // debugPrint("🌐 Accept-Language: $acceptLanguage");
      // debugPrint("🔄 Starting page reload...");
      
      await webViewController.loadUrl(
        urlRequest: URLRequest(
          url: currentUrl,
          headers: {'Accept-Language': acceptLanguage},
        ),
      );
      
      // debugPrint("✅ Page reloaded successfully with language: $newLanguageCode");
      // debugPrint("🌐🌐🌐 LANGUAGE CHANGE COMPLETE 🌐🌐🌐");
      
      // Show a snackbar to confirm language change
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '🌐 Page reloaded in ${newLanguageCode.toUpperCase()}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.green,
          ),
        );
      }
    } else {
      debugPrint("❌ Cannot reload: URL is null");
    }
  }

  /// Handle back button press with double-tap to exit
  static Future<bool> handleBackPress({
    required BuildContext context,
    required InAppWebViewController? webViewController,
    required TabCubit tabCubit,
    required bool isSearchFocused,
    required bool isTyping,
    required List<String> searchSuggestions,
    required DateTime? lastBackPressed,
    required Function() onCloseSuggestions,
    required Function() onExitApp,
  }) async {
    // 1️⃣ If suggestions are open → Close suggestions
    if (isSearchFocused || (isTyping && searchSuggestions.isNotEmpty)) {
      onCloseSuggestions();
      return false; // Don't exit
    }

    // 2️⃣ If WebView can go back → Navigate back in WebView
    if (webViewController != null) {
      final canGoBack = await webViewController.canGoBack();
      if (canGoBack) {
        await webViewController.goBack();
        return false; // Don't exit
      }
    }

    // 3️⃣ Show "Press again to exit" message
    final now = DateTime.now();
    if (lastBackPressed == null || 
        now.difference(lastBackPressed) > const Duration(seconds: 2)) {
      
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Nhấn Back lần nữa để thoát'),
            duration: Duration(seconds: 2),
          ),
        );
      }
      return false; // Don't exit
    }

    // 4️⃣ Second press within 2 seconds → Exit app
    await handleTabSavingOnExit(tabCubit);
    onExitApp();
    return true; // Allow exit
  }
}

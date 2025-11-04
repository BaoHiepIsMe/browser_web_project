import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/device_selector.dart';
import 'package:provider/provider.dart';
import 'package:browser_web_project/core/providers/language_provider.dart';
import 'package:browser_web_project/features/browser/services/popup_settings_service.dart';
import 'package:browser_web_project/features/browser/services/advanced_popup_blocker_service.dart';

class BrowserWebView extends StatefulWidget {
  final String? savedUrlToLoad;
  final String initialUrl;
  final DeviceType deviceType;
  final Function(InAppWebViewController) onWebViewCreated;
  final Function(InAppWebViewController, WebUri?) onLoadStop;
  final Function(InAppWebViewController, int) onProgressChanged;
  final Future<bool?> Function(InAppWebViewController, CreateWindowAction)
  onCreateWindow;
  final Function(InAppWebViewController, DownloadStartRequest) onDownloadStart;
  final Function(InAppWebViewHitTestResult) onCreateContextMenu;
  final Widget? fullscreenButton; // Add fullscreen button as parameter

  const BrowserWebView({
    super.key,
    required this.savedUrlToLoad,
    required this.initialUrl,
    required this.deviceType,
    required this.onWebViewCreated,
    required this.onLoadStop,
    required this.onProgressChanged,
    required this.onCreateWindow,
    required this.onDownloadStart,
    required this.onCreateContextMenu,
    this.fullscreenButton, // Optional fullscreen button
  });

  @override
  State<BrowserWebView> createState() => _BrowserWebViewState();
}

class _BrowserWebViewState extends State<BrowserWebView> {
  bool _allowPopups = true;

  @override
  void initState() {
    super.initState();
    _loadPopupSettings();
  }

  Future<void> _loadPopupSettings() async {
    final allowPopups = await PopupSettingsService.instance.getAllowPopups();
    if (mounted) {
      setState(() {
        _allowPopups = allowPopups;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get current language from provider
    final languageProvider = Provider.of<LanguageProvider>(context);
    final currentLanguageCode = languageProvider.currentLocale.languageCode;
    final currentLanguageName = languageProvider.currentLanguageName;
    
    // debugPrint("🌐 BrowserWebView build - Current Language: $currentLanguageCode ($currentLanguageName)");

    return Stack(
      children: [
        
        InAppWebView(
          initialSettings: InAppWebViewSettings(
            javaScriptEnabled: true,
            supportZoom: true,
        disableContextMenu: true,
        useShouldOverrideUrlLoading: true,
        useOnDownloadStart: true,
        javaScriptCanOpenWindowsAutomatically: _allowPopups,
        supportMultipleWindows: _allowPopups,
        // Set preferred language based on app settings
        preferredContentMode: UserPreferredContentMode.MOBILE,
      ),
      onWebViewCreated: (controller) async {
        await widget.onWebViewCreated(controller);

        // Get Accept-Language header based on current language
        String acceptLanguage;
        switch (currentLanguageCode) {
          case 'vi':
            acceptLanguage = 'vi-VN,vi;q=0.9,en;q=0.8';
            break;
          case 'en':
          default:
            acceptLanguage = 'en-US,en;q=0.9,vi-VN;q=0.8,vi;q=0.7';
        }

        // Apply UA and language settings based on device type
        await controller.setSettings(
          settings: InAppWebViewSettings(
            userAgent:
                widget.deviceType == DeviceType.mobile
                    ? "Mozilla/5.0 (iPhone; CPU iPhone OS 14_7_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/14.1.2 Mobile/15E148 Safari/604.1"
                    : "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36",
          ),
        );

        // Inject JavaScript to set navigator language
        await controller.evaluateJavascript(source: """
          (function() {
            Object.defineProperty(navigator, 'language', {
              get: function() { return '$currentLanguageCode'; }
            });
            Object.defineProperty(navigator, 'languages', {
              get: function() { return ['$currentLanguageCode']; }
            });
          })();
        """);
        
        // 🚫 Inject Advanced Popup Blocker (covers ALL popup scenarios)
        await AdvancedPopupBlockerService.injectAdvancedBlocker(controller);
        
        // Load saved URL or initial URL with language header
        if (widget.savedUrlToLoad != null) {
          await controller.loadUrl(
            urlRequest: URLRequest(
              url: WebUri('${widget.savedUrlToLoad!}?lang=$currentLanguageCode'),
              headers: {'Accept-Language': acceptLanguage},
            ),
          );
          // debugPrint("🌐 Loading URL: ${widget.savedUrlToLoad} with language: $currentLanguageCode");
        } else {
          await controller.loadUrl(
            urlRequest: URLRequest(
              url: WebUri(widget.initialUrl),
              headers: {'Accept-Language': acceptLanguage},
            ),
          );
          // debugPrint("🌐 Loading initial URL: ${widget.initialUrl} with language: $currentLanguageCode");
        }
        // final urlToLoad =
        //     savedUrlToLoad?.isNotEmpty == true ? savedUrlToLoad! : initialUrl;
        // debugPrint("🌐 Loading URL: $urlToLoad (saved: $savedUrlToLoad, initial: $initialUrl)");
        // await controller.loadUrl(
        //   urlRequest: URLRequest(url: WebUri(urlToLoad)),
        // );
      },
      onLoadStop: (controller, url) async {
        // Re-inject popup blocker after each navigation
        await AdvancedPopupBlockerService.reinjectOnNavigation(controller);
        
        // Call original onLoadStop handler
        await widget.onLoadStop(controller, url);
      },
      onProgressChanged: widget.onProgressChanged,
      onCreateWindow: widget.onCreateWindow,
      onDownloadStartRequest: widget.onDownloadStart,
      contextMenu: ContextMenu(
        settings: ContextMenuSettings(hideDefaultSystemContextMenuItems: true),
        onCreateContextMenu: widget.onCreateContextMenu,
      ),
        ),

        // Add fullscreen button if provided
        if (widget.fullscreenButton != null) widget.fullscreenButton!,
      ],
    );
  }
}

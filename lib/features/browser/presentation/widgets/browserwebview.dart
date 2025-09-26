import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/device_selector.dart';

class BrowserWebView extends StatelessWidget {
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
  });

  @override
  Widget build(BuildContext context) {
    return InAppWebView(
      initialSettings: InAppWebViewSettings(
        javaScriptEnabled: true,
        supportZoom: true,
        disableContextMenu: true,
        useShouldOverrideUrlLoading: true,
        useOnDownloadStart: true,
        javaScriptCanOpenWindowsAutomatically: true,
        supportMultipleWindows: true,
      ),
      onWebViewCreated: (controller) async {
        await onWebViewCreated(controller);

        // Apply UA based on device type
        await controller.setSettings(
          settings: InAppWebViewSettings(
            userAgent:
                deviceType == DeviceType.mobile
                    ? "Mozilla/5.0 (iPhone; CPU iPhone OS 14_7_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/14.1.2 Mobile/15E148 Safari/604.1"
                    : "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36",
          ),
        );

        // Load saved URL or initial URL
        if (savedUrlToLoad != null) {
          await controller.loadUrl(
            urlRequest: URLRequest(url: WebUri(savedUrlToLoad!)),
          );
          debugPrint("🌐 Loading URL: $savedUrlToLoad");
        } else {
          await controller.loadUrl(
            urlRequest: URLRequest(url: WebUri(initialUrl)),
          );
          debugPrint("🌐 Loading initial URL: $initialUrl");
          debugPrint("🌐 Loading URL: $savedUrlToLoad");
        }
        // final urlToLoad =
        //     savedUrlToLoad?.isNotEmpty == true ? savedUrlToLoad! : initialUrl;
        // debugPrint("🌐 Loading URL: $urlToLoad (saved: $savedUrlToLoad, initial: $initialUrl)");
        // await controller.loadUrl(
        //   urlRequest: URLRequest(url: WebUri(urlToLoad)),
        // );
      },
      onLoadStop: onLoadStop,
      onProgressChanged: onProgressChanged,
      onCreateWindow: onCreateWindow,
      onDownloadStartRequest: onDownloadStart,
      contextMenu: ContextMenu(
        settings: ContextMenuSettings(hideDefaultSystemContextMenuItems: true),
        onCreateContextMenu: onCreateContextMenu,
      ),
    );
  }
}

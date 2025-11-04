import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:browser_web_project/features/homepage/presentation/cubits/homepage_cubit.dart';
import 'package:browser_web_project/features/container_tab/presentation/cubits/tab_cubit.dart';
import 'package:browser_web_project/features/settings/presentation/screens/action_setting.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/acction_select.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/device_selector.dart';
import 'package:browser_web_project/features/browser/services/app_state_service.dart';
import 'package:browser_web_project/features/browser/presentation/helpers/navigation_helper.dart';

/// Helper class for handling BrowserToolbar action callbacks
class ToolbarActionsHelper {
  /// Handle home button press
  static Future<void> handleHome({
    required BuildContext context,
    required InAppWebViewController? webViewController,
    required Function(String url) onUrlChanged,
  }) async {
    final homepageCubit = context.read<HomepageCubit>();
    await homepageCubit.loadHomepage();
    final state = homepageCubit.state;
    
    state.maybeWhen(
      loaded: (url) {
        webViewController?.loadUrl(urlRequest: URLRequest(url: WebUri(url)));
        onUrlChanged(url);
      },
      orElse: () {},
    );
  }

  /// Handle bookmarks button press
  static Future<void> handleBookmarks({
    required BuildContext context,
    required InAppWebViewController? webViewController,
  }) async {
    final title = await webViewController?.getTitle();
    final url = (await webViewController?.getUrl())?.toString();
    
    if (title != null && url != null && context.mounted) {
      Navigator.pushNamed(
        context,
        '/bookmarks',
        arguments: {'title': title, 'url': url},
      );
    }
  }

  /// Handle reload button press
  static void handleReload(InAppWebViewController? webViewController) {
    webViewController?.reload();
  }

  /// Handle back button press
  static Future<void> handleBack(InAppWebViewController? webViewController) async {
    if (await webViewController?.canGoBack() ?? false) {
      webViewController?.goBack();
    }
  }

  /// Handle forward button press
  static Future<void> handleForward(InAppWebViewController? webViewController) async {
    if (await webViewController?.canGoForward() ?? false) {
      webViewController?.goForward();
    }
  }

  /// Handle more button press - show options menu
  static Future<void> handleMore({
    required BuildContext context,
    required InAppWebViewController? webViewController,
    required DeviceType currentDeviceType,
    required Function(DeviceType) onDeviceSwitch,
    required Function(String) onUrlSelected,
    required Function() onFullscreenToggle,
  }) async {
    final title = await webViewController?.getTitle();
    final url = (await webViewController?.getUrl())?.toString();
    
    if (context.mounted) {
      showOptions(
        context,
        title,
        url,
        currentDeviceType,
        onDeviceSwitch,
        webViewController,
        onUrlSelected: onUrlSelected,
        onFullscreenToggle: onFullscreenToggle,
      );
    }
  }

  /// Handle settings button press
  static void handleSettings(BuildContext context) {
    showOptionSetting(context);
  }

  /// Handle tabs button press
  static Future<void> handleTabs({
    required BuildContext context,
    required InAppWebViewController? webViewController,
    required int? tabId,
  }) async {
    final title = await webViewController?.getTitle();
    final url = (await webViewController?.getUrl())?.toString();
    final screenshot = await webViewController?.takeScreenshot();
    
    if (!context.mounted) return;
    
    final int id = tabId ?? 1;
    
    if (screenshot != null) {
      context.read<TabCubit>().addOrUpdateTab(
        id,
        thumbnail: screenshot,
        url: url ?? "",
        title: title ?? "",
      );
    }

    Navigator.pushNamed(context, '/tab');
  }

  /// Handle downloads button press
  static void handleDownloads(BuildContext context) {
    Navigator.pushNamed(context, '/downloads');
  }

  /// Handle history button press
  static Future<void> handleHistory(
    BuildContext context, 
    InAppWebViewController? webViewController,
  ) async {
    final result = await Navigator.pushNamed(context, '/history');
    
    // If a URL was returned from HistoryScreen, navigate to it
    if (result != null && result is String && webViewController != null) {
      NavigationHelper.navigateToUrl(webViewController, result);
    }
  }

  /// Handle desktop view toggle
  static void handleDesktopView({
    required DeviceType currentDeviceType,
    required Function(DeviceType) onDeviceSwitch,
  }) {
    final newDeviceType = currentDeviceType == DeviceType.mobile 
        ? DeviceType.desktop 
        : DeviceType.mobile;
    onDeviceSwitch(newDeviceType);
  }

  /// Handle share button press
  static Future<void> handleShare(InAppWebViewController? webViewController) async {
    final url = (await webViewController?.getUrl())?.toString();
    final title = await webViewController?.getTitle();
    
    if (url != null) {
      await Share.share(
        url,
        subject: title ?? 'Shared from Browser',
      );
    }
  }

  /// Handle fullscreen toggle
  static Future<void> handleFullscreenToggle({
    required bool isFullScreen,
    required Function(bool) onFullscreenChanged,
  }) async {
    final newFullScreenState = !isFullScreen;
    onFullscreenChanged(newFullScreenState);
    await AppStateService.saveFullScreenState(newFullScreenState);
  }
}

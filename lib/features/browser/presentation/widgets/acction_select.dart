import 'dart:io' show Platform;

import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:browser_web_project/features/bookmark/bookmark.dart';
import 'package:browser_web_project/features/homepage/homepage.dart';
import 'package:browser_web_project/features/browser/browser.dart';
import 'package:browser_web_project/features/browser/services/toolbar_settings_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class BrowserActionSheet {
  final BuildContext context;
  final String? title;
  final String? url;
  final DeviceType? currentDeviceType;
  final Function(DeviceType)? onDeviceChanged;
  final InAppWebViewController? webViewController;
  final Function(String)? onUrlSelected;
  final VoidCallback? onFullscreenToggle;

  const BrowserActionSheet({
    required this.context,
    this.title,
    this.url,
    this.currentDeviceType,
    this.onDeviceChanged,
    this.webViewController,
    this.onUrlSelected,
    this.onFullscreenToggle,
  });

  /// Get external browser name based on platform
  String _getExternalBrowserName() {
    try {
      if (Platform.isAndroid) {
        debugPrint('🤖 [Platform] Detected: Android');
        return 'Chrome';
      } else if (Platform.isIOS) {
        debugPrint('🍎 [Platform] Detected: iOS');
        return 'Safari';
      } else if (Platform.isWindows) {
        debugPrint('🪟 [Platform] Detected: Windows');
        return 'Edge';
      } else if (Platform.isMacOS) {
        debugPrint('🍎 [Platform] Detected: macOS');
        return 'Safari';
      } else if (Platform.isLinux) {
        debugPrint('🐧 [Platform] Detected: Linux');
        return 'Browser';
      } else {
        debugPrint('❓ [Platform] Unknown platform');
        return 'Browser';
      }
    } catch (e) {
      debugPrint('⚠️ [Platform] Error detecting platform: $e');
      return 'Browser';
    }
  }

  /// Get localized text for "Open in [Browser]"
  String _getOpenInBrowserText() {
    final browserName = _getExternalBrowserName();

    // Log platform info on app start
    debugPrint('📱 [BrowserActionSheet] Platform: ${Platform.operatingSystem}');
    debugPrint(
      '📱 [BrowserActionSheet] Version: ${Platform.operatingSystemVersion}',
    );
    debugPrint('🌐 [BrowserActionSheet] External browser: $browserName');

    if (Platform.isAndroid) {
      return context.l10n.openInChrome;
    } else if (Platform.isIOS) {
      return context.l10n.openInSafari;
    } else if (Platform.isWindows) {
      return context.l10n.openInEdge;
    } else if (Platform.isMacOS) {
      return context.l10n.openInSafari;
    } else {
      return context.l10n.openInBrowser;
    }
  }

  Future<void> show() async {
    final String urlUse = url ?? "";

    // Lấy theme provider để thay đổi màu theo chủ đề
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.selectedColor;

    // Lấy cài đặt toolbar để biết nút nào đã hiển thị
    final toolbarSettings =
        await ToolbarSettingsService.instance.getAllSettings();

    void setBookMarks(BuildContext context, String title, String url) {
      if (title.isNotEmpty && url.isNotEmpty) {
        context.read<BookmarkCubit>().add(
          BookmarkEntity(title: title, url: url),
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("${context.l10n.bookmarkedTitle}: $title")),
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l10n.error)));
      }
    }

    String getDeviceSwitchText() {
      if (currentDeviceType == null) return context.l10n.switchToDesktop;

      switch (currentDeviceType!) {
        case DeviceType.mobile:
          return context.l10n.switchToDesktop;
        case DeviceType.desktop:
          return context.l10n.switchToMobile;
      }
    }

    DeviceType getNextDeviceType() {
      if (currentDeviceType == null) return DeviceType.desktop;

      switch (currentDeviceType!) {
        case DeviceType.mobile:
          return DeviceType.desktop;
        case DeviceType.desktop:
          return DeviceType.mobile;
      }
    }

    // Tạo danh sách actions động dựa trên cài đặt toolbar
    List<CupertinoActionSheetAction> actions = [];

    if (toolbarSettings['showHome'] != true) {
      actions.add(
        CupertinoActionSheetAction(
          onPressed: () async {
            Navigator.pop(context);
            // Navigate to home page
            final homepageState = context.read<HomepageCubit>().state;
            homepageState.maybeWhen(
              loaded: (url) {
                if (url.isNotEmpty && onUrlSelected != null) {
                  onUrlSelected!(url);
                }
              },
              orElse: () {
                // Nếu không có homepage được set, navigate về trang mặc định
                if (onUrlSelected != null) {
                  onUrlSelected!("https://www.google.com");
                }
              },
            );
          },
          child: Text(
            context.l10n.goToHomepage,
            style: TextStyle(color: iconColor),
          ),
        ),
      );
    }

    if (toolbarSettings['showDownloads'] != true) {
      actions.add(
        CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(context);
            Navigator.pushNamed(context, '/downloads');
          },
          child: Text(
            context.l10n.downloads,
            style: TextStyle(color: iconColor),
          ),
        ),
      );

      // View Bookmarks - luôn hiển thị
      actions.add(
        CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(context);
            Navigator.pushNamed(context, '/bookmarks');
          },
          child: Text(
            context.l10n.viewBookmarks,
            style: TextStyle(color: iconColor),
          ),
        ),
      );
    }

    // Chỉ hiển thị History nếu không có trên toolbar
    if (toolbarSettings['showHistory'] != true) {
      actions.add(
        CupertinoActionSheetAction(
          onPressed: () async {
            Navigator.pop(context);

            // Navigate to history and wait for result
            final selectedUrl = await Navigator.pushNamed(context, '/history');

            // If URL was selected from history, navigate to it
            if (selectedUrl != null &&
                selectedUrl is String &&
                onUrlSelected != null) {
              onUrlSelected!(selectedUrl);
            }
          },
          child: Text(
            context.l10n.viewHistory,
            style: TextStyle(color: iconColor),
          ),
        ),
      );
    }

    if (toolbarSettings['showReload'] != true) {
      // Reload Page - chỉ hiển thị nếu không có trên toolbar
      actions.add(
        CupertinoActionSheetAction(
          onPressed: () async {
            Navigator.pop(context);
            await webViewController?.reload();
          },
          child: Text(
            context.l10n.reloadPage,
            style: TextStyle(color: iconColor),
          ),
        ),
      );
    }

    // Toggle Fullscreen - chỉ hiển thị nếu fullscreen button bị ẩn
    if (toolbarSettings['hideFullScreenButton'] == true &&
        onFullscreenToggle != null) {
      actions.add(
        CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(context);
            onFullscreenToggle!();
          },
          child: Text(
            context.l10n.toggleFullscreen,
            style: TextStyle(color: iconColor),
          ),
        ),
      );
    }

    // Chỉ hiển thị Desktop View nếu không có trên toolbar
    if (toolbarSettings['showDesktopView'] != true) {
      actions.add(
        CupertinoActionSheetAction(
          onPressed: () async {
            Navigator.pop(context);
            // xử lý desktop
            if (onDeviceChanged != null) {
              final nextDeviceType = getNextDeviceType();
              onDeviceChanged!(nextDeviceType);
              await webViewController?.reload();
            }
          },
          child: Text(
            getDeviceSwitchText(),
            style: TextStyle(color: iconColor),
          ),
        ),
      );
    }

    // Chỉ hiển thị Share nếu không có trên toolbar
    if (toolbarSettings['showShare'] != true) {
      actions.add(
        CupertinoActionSheetAction(
          onPressed: () async {
            Navigator.pop(context);
            Share.share(url ?? "");
          },
          child: Text(
            context.l10n.shareThisPage,
            style: TextStyle(color: iconColor),
          ),
        ),
      );
    }

    // Set as Home Page - luôn hiển thị vì không có trên toolbar
    actions.add(
      CupertinoActionSheetAction(
        onPressed: () async {
          Navigator.pop(context);
          if (url == null || url?.isEmpty == true) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(context.l10n.cannotSaveEmptyUrl)),
            );
            return;
          }
          try {
            await context.read<HomepageCubit>().saveHomepage(
              HomePageEntity(url: url!),
            );
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(context.l10n.setHomepageSuccess)),
            );
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("${context.l10n.errorSavingHomepage}: $e"),
              ),
            );
          }
        },
        child: Text(
          context.l10n.setAsHomepage,
          style: TextStyle(color: iconColor),
        ),
      ),
    );

    // Chỉ hiển thị Bookmarks nếu không có trên toolbar
    actions.add(
      CupertinoActionSheetAction(
        onPressed: () {
          Navigator.pop(context);
          setBookMarks(context, title ?? "", url ?? "");
        },
        child: Text(
          context.l10n.addToBookmarks,
          style: TextStyle(color: iconColor),
        ),
      ),
    );

    // Home - luôn hiển thị

    // Open in External Browser (Chrome/Safari/Edge based on platform)
    actions.add(
      CupertinoActionSheetAction(
        onPressed: () async {
          Navigator.pop(context);
          final Uri uri = Uri.parse(urlUse);

          debugPrint('🌐 [OpenExternal] Opening URL: $urlUse');
          debugPrint('🌐 [OpenExternal] Platform: ${Platform.operatingSystem}');
          debugPrint('🌐 [OpenExternal] Browser: ${_getExternalBrowserName()}');

          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
            debugPrint(
              '✅ [OpenExternal] URL opened successfully in ${_getExternalBrowserName()}',
            );
          } else {
            debugPrint('❌ [OpenExternal] Cannot launch URL: $urlUse');
            throw '${context.l10n.cannotOpenUrl} $url';
          }
        },
        child: Text(
          _getOpenInBrowserText(),
          style: TextStyle(color: iconColor),
        ),
      ),
    );

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Options",
      barrierColor: Colors.black54, // nền mờ
      transitionDuration: const Duration(milliseconds: 280), // tốc độ animation
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Material(
            color: Colors.transparent,
            child: CupertinoActionSheet(
              actions: actions,
              cancelButton: CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.pop(context);
                },
                isDestructiveAction: false,
                child: Text(
                  context.l10n.cancel,
                  style: TextStyle(
                    color: iconColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 1), // từ dưới lên
            end: Offset.zero,
          ).animate(
            CurvedAnimation(
              parent: anim1,
              curve: Curves.easeOutCubic, // mượt hơn
            ),
          ),
          child: FadeTransition(
            opacity: CurvedAnimation(parent: anim1, curve: Curves.easeIn),
            child: child,
          ),
        );
      },
    );
  }
}

// Hàm static để tương thích ngược với code cũ
void showOptions(
  BuildContext context,
  String? title,
  String? url,
  DeviceType? currentDeviceType,
  Function(DeviceType)? onDeviceChanged,
  InAppWebViewController? webViewController, {
  Function(String)? onUrlSelected,
  VoidCallback? onFullscreenToggle,
}) async {
  final actionSheet = BrowserActionSheet(
    context: context,
    title: title,
    url: url,
    currentDeviceType: currentDeviceType,
    onDeviceChanged: onDeviceChanged,
    webViewController: webViewController,
    onUrlSelected: onUrlSelected,
    onFullscreenToggle: onFullscreenToggle,
  );

  await actionSheet.show();
}

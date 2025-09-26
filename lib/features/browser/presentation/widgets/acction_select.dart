import 'package:browser_web_project/features/bookmark/bookmark.dart';
import 'package:browser_web_project/features/homepage/homepage.dart';
import 'package:browser_web_project/features/browser/browser.dart';
import 'package:browser_web_project/features/browser/services/toolbar_settings_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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

  Future<void> show() async {
    final String urlUse = url ?? "";
    
    // Lấy cài đặt toolbar để biết nút nào đã hiển thị
    final toolbarSettings = await ToolbarSettingsService.instance.getAllSettings();

    void setBookMarks(BuildContext context, String title, String url) {
      if (title.isNotEmpty && url.isNotEmpty) {
        context.read<BookmarkCubit>().add(BookmarkEntity(title: title, url: url));
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Bookmarked: $title")));
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Error")));
      }
    }

    String getDeviceSwitchText() {
      if (currentDeviceType == null) return "Switch to Desktop Website";

      switch (currentDeviceType!) {
        case DeviceType.mobile:
          return "Switch to Desktop Website";
        case DeviceType.desktop:
          return "Switch to Mobile Website";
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
        child: const Text(
          "Go to Home Page",
          style: TextStyle(color: CupertinoColors.activeBlue),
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
        child: const Text(
          "Downloads",
          style: TextStyle(color: CupertinoColors.activeBlue),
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
        child: const Text(
          "View Bookmarks",
          style: TextStyle(color: CupertinoColors.activeBlue),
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
            final selectedUrl = await Navigator.pushNamed(
              context,
              '/history',
            );

            // If URL was selected from history, navigate to it
            if (selectedUrl != null &&
                selectedUrl is String &&
                onUrlSelected != null) {
              onUrlSelected!(selectedUrl);
            }
          },
          child: const Text(
            "View History",
            style: TextStyle(color: CupertinoColors.activeBlue),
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
        child: const Text(
          "Reload Page",
          style: TextStyle(color: CupertinoColors.activeBlue),
        ),
      ),
    );
    }

    // Toggle Fullscreen - chỉ hiển thị nếu fullscreen button bị ẩn
    if (toolbarSettings['hideFullScreenButton'] == true && onFullscreenToggle != null) {
      actions.add(
        CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(context);
            onFullscreenToggle!();
          },
          child: const Text(
            "Toggle Fullscreen",
            style: TextStyle(color: CupertinoColors.activeBlue),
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
            style: const TextStyle(color: CupertinoColors.activeBlue),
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
          child: const Text(
            "Share this Page",
            style: TextStyle(color: CupertinoColors.activeBlue),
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
              const SnackBar(content: Text("Không thể lưu: URL rỗng")),
            );
            return;
          }
          try {
            await context.read<HomepageCubit>().saveHomepage(
              HomePageEntity(url: url!),
            );
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Đã đặt làm trang chủ")),
            );
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Lỗi khi lưu trang chủ: $e")),
            );
          }
        },
        child: const Text(
          "Set as Home Page",
          style: TextStyle(color: CupertinoColors.activeBlue),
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
        child: const Text(
          "Add to Bookmarks",
          style: TextStyle(color: CupertinoColors.activeBlue),
        ),
      ),
    );


    // Home - luôn hiển thị
    

    // Open in Chrome - luôn hiển thị
    actions.add(
      CupertinoActionSheetAction(
        onPressed: () async {
          Navigator.pop(context);
          final Uri uri = Uri.parse(urlUse);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          } else {
            throw 'Không mở được $url';
          }
        },
        child: const Text(
          "Open in Chrome",
          style: TextStyle(color: CupertinoColors.activeBlue),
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
              child: const Text(
                "Cancel",
                style: TextStyle(
                  color: CupertinoColors.activeBlue,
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

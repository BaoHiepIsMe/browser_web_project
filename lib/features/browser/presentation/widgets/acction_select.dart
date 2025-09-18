import 'package:browser_web_project/features/bookmark/domain/entities/bookmark_entity.dart';
import 'package:browser_web_project/features/bookmark/presentation/cubits/bookmark_cubit.dart';
import 'package:browser_web_project/features/homepage/domain/entities/home_page_entity.dart';
import 'package:browser_web_project/features/homepage/presentation/cubits/homepage_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/device_selector.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';


void showOptions(BuildContext context, String? title, String? url,DeviceType? currentDeviceType,
  Function(DeviceType)? onDeviceChanged,InAppWebViewController? webViewController, {Function(String)? onUrlSelected}) {
  final String urlUse = url ?? "";

  void setBookMarks(BuildContext context, String title, String url) {
    if (title.isNotEmpty && url.isNotEmpty) {
      context.read<BookmarkCubit>().add(
        BookmarkEntity(title: title, url: url),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Bookmarked: $title")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error")),
      );
    }
  }

  String _getDeviceSwitchText() {
    if (currentDeviceType == null) return "Switch to Desktop Website";
    
    switch (currentDeviceType) {
      case DeviceType.mobile:
        return "Switch to Desktop Website";
      case DeviceType.desktop:
        return "Switch to Mobile Website";
    }
  }

  DeviceType _getNextDeviceType() {
    if (currentDeviceType == null) return DeviceType.desktop;
    
    switch (currentDeviceType) {
      case DeviceType.mobile:
        return DeviceType.desktop;
      case DeviceType.desktop:
        return DeviceType.mobile;
    }
  }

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
            actions: [
              CupertinoActionSheetAction(
                onPressed: () async {
                  Navigator.pop(context);
                  
                  // Navigate to history and wait for result
                  final selectedUrl = await Navigator.pushNamed(context, '/history');
                  
                  // If URL was selected from history, navigate to it
                  if (selectedUrl != null && selectedUrl is String && onUrlSelected != null) {
                    onUrlSelected(selectedUrl);
                  }
                },
                child: const Text("View History",
                    style: TextStyle(color: CupertinoColors.activeBlue)),
              ),
              CupertinoActionSheetAction(
                onPressed: () async {
                  Navigator.pop(context);
                  // xử lý desktop
                  if (onDeviceChanged != null){
                    final nextDeviceType = _getNextDeviceType();
                    onDeviceChanged(nextDeviceType);
                    await webViewController?.reload();


                  }
                },
                child:  Text(_getDeviceSwitchText(),
                    style: TextStyle(color: CupertinoColors.activeBlue)),
              ),
              CupertinoActionSheetAction(
                onPressed: () async {
                  Navigator.pop(context);
                  Share.share(url ?? "");
                },
                child: const Text("Share this Page",
                    style: TextStyle(color: CupertinoColors.activeBlue)),
              ),
              CupertinoActionSheetAction(
                onPressed: () async {
                  Navigator.pop(context);
                  if (url == null || url.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Không thể lưu: URL rỗng")),
                    );
                    return;
                  }
                  try {
                    await context.read<HomepageCubit>().saveHomepage(
                          HomePageEntity(url: url),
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
                child: const Text("Set as Home Page",
                    style: TextStyle(color: CupertinoColors.activeBlue)),
              ),
              CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.pop(context);
                  setBookMarks(context, title!, url!);
                },
                child: const Text("Add to Bookmarks",
                    style: TextStyle(color: CupertinoColors.activeBlue)),
              ),
              CupertinoActionSheetAction(
                onPressed: () async {
                  Navigator.pop(context);
                  final Uri uri = Uri.parse(urlUse);
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri,
                        mode: LaunchMode.externalApplication);
                  } else {
                    throw 'Không mở được $url';
                  }
                },
                child: const Text("Open in Chrome",
                    style: TextStyle(color: CupertinoColors.activeBlue)),
              ),
            ],
            cancelButton: CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context);
              },
              isDestructiveAction: false,
              child: const Text("Cancel",
                  style: TextStyle(
                      color: CupertinoColors.activeBlue,
                      fontWeight: FontWeight.bold)),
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
        ).animate(CurvedAnimation(
          parent: anim1,
          curve: Curves.easeOutCubic, // mượt hơn
        )),
        child: FadeTransition(
          opacity: CurvedAnimation(
            parent: anim1,
            curve: Curves.easeIn,
          ),
          child: child,
        ),
      );
    },
  );
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/device_selector.dart';

class BrowserToolbar extends StatelessWidget {
  final InAppWebViewController? webViewController;
  final VoidCallback onHome;
  final VoidCallback onBookmarks;
  final VoidCallback onReload;
  final VoidCallback onBack;
  final VoidCallback onForward;
  final VoidCallback onMore;
  final VoidCallback onSettings;
  final VoidCallback onTabs;
  final VoidCallback onDownloads;

  const BrowserToolbar({
    super.key,
    required this.webViewController,
    required this.onHome,
    required this.onBookmarks,
    required this.onReload,
    required this.onBack,
    required this.onForward,
    required this.onMore,
    required this.onSettings,
    required this.onTabs,
    required this.onDownloads,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildToolbarButton(
          icon: Icons.home,
          onPressed: onHome,
        ),
        _buildToolbarButton(
          icon: Icons.bookmarks,
          onPressed: onBookmarks,
        ),
        _buildToolbarButton(
          icon: Icons.replay,
          onPressed: onReload,
        ),
        _buildToolbarButton(
          icon: Icons.arrow_back_ios,
          onPressed: onBack,
        ),
        _buildToolbarButton(
          icon: Icons.arrow_forward_ios,
          onPressed: onForward,
        ),
        _buildToolbarButton(
          icon: Icons.more_horiz,
          onPressed: onMore,
        ),
        _buildToolbarButton(
          icon: Icons.settings,
          onPressed: onSettings,
        ),
        _buildToolbarButton(
          icon: Icons.grid_view,
          onPressed: onTabs,
        ),
        _buildToolbarButton(
          icon: Icons.download,
          onPressed: onDownloads,
        ),
      ],
    );
  }

  Widget _buildToolbarButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: SizedBox(
        width: 35,
        height: 40,
        child: IconButton(
          icon: Icon(icon),
          color: CupertinoColors.activeBlue,
          onPressed: onPressed,
        ),
      ),
    );
  }
}
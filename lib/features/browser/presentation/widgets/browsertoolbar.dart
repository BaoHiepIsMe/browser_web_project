
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:provider/provider.dart';
import 'package:browser_web_project/core/providers/theme_provider.dart';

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
        _buildToolbarButton(context, icon: Icons.home_outlined, onPressed: onHome),
        _buildToolbarButton(context, icon: Icons.bookmarks_outlined, onPressed: onBookmarks),
        _buildToolbarButton(context, icon: Icons.replay, onPressed: onReload),
        _buildToolbarButton(context, icon: Icons.arrow_back_ios, onPressed: onBack),
        _buildToolbarButton(
          context,
          icon: Icons.arrow_forward_ios,
          onPressed: onForward,
        ),
        _buildToolbarButton(context, icon: Icons.more_horiz_outlined, onPressed: onMore),
        _buildToolbarButton(context, icon: Icons.settings, onPressed: onSettings),
        _buildToolbarButton(context, icon: Icons.grid_view, onPressed: onTabs),
        _buildToolbarButton(context, icon: Icons.download, onPressed: onDownloads),
      ],
    );
  }

  Widget _buildToolbarButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: SizedBox(
        width: 35,
        height: 40,
        child: IconButton(
          icon: Icon(icon, color: iconColor),
          onPressed: onPressed,
        ),
      ),
    );
  }
}

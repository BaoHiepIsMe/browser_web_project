import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';

class DownloadAppBar extends StatelessWidget {
  final VoidCallback? onClose, onDelete;
  const DownloadAppBar({super.key, this.onClose, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: BrowserColors.getScaffoldBackground(isDarkMode),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              Icons.arrow_back, 
              color: BrowserColors.getPrimaryTextColor(isDarkMode),
            ),
            onPressed: onClose,
          ),
          Expanded(
            child: Text(
              "Downloads",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: BrowserColors.getPrimaryTextColor(isDarkMode),
              ),
            ),
          ),
          IconButton(
            onPressed: onDelete,
            icon: Icon(
              Icons.delete_sweep, 
              color: isDarkMode ? BrowserColors.darkError : BrowserColors.lightError,
            ),
            tooltip: 'Clear all downloads',
          ),
        ],
      ),
    );
  }
}

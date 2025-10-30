import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';

class DownloadAppBar extends StatelessWidget {
  final VoidCallback? onClose, onDelete;
  const DownloadAppBar({super.key, this.onClose, this.onDelete});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // ✅ Initialize responsive
    
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.padding, // ✅ Responsive horizontal padding
        vertical: SizeConfig.padding * 0.75, // ✅ Responsive vertical padding
      ),
      decoration: BoxDecoration(
        color: BrowserColors.getScaffoldBackground(isDarkMode),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              Icons.arrow_back, 
              color: BrowserColors.getPrimaryTextColor(isDarkMode),
              size: SizeConfig.scaledIconSize(24), // ✅ Responsive icon size
            ),
            onPressed: onClose,
          ),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                context.l10n.downloads,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: SizeConfig.fontSize('h2'), // ✅ Responsive font size
                  fontWeight: FontWeight.w600,
                  color: BrowserColors.getPrimaryTextColor(isDarkMode),
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: onDelete,
            icon: Icon(
              Icons.delete_sweep, 
              color: isDarkMode ? BrowserColors.darkError : BrowserColors.lightError,
              size: SizeConfig.scaledIconSize(24), // ✅ Responsive icon size
            ),
            tooltip: context.l10n.clearAllDownloadsTooltip,
          ),
        ],
      ),
    );
  }
}

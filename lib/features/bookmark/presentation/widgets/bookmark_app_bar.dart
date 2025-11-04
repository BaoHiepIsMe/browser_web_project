import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:provider/provider.dart';

class BookmarkAppBar extends StatelessWidget {
  final bool isEditMode;
  final VoidCallback onToggleEditMode;

  const BookmarkAppBar({
    super.key,
    required this.isEditMode,
    required this.onToggleEditMode,
  });

  @override
  Widget build(BuildContext context) {
    // Initialize SizeConfig for responsive sizing
    SizeConfig.init(context);
    
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    
    // Responsive values
    final horizontalPadding = SizeConfig.padding;
    final verticalPadding = SizeConfig.heightPercent(1.4);
    final titleFontSize = SizeConfig.fontSize('h3');
    final buttonFontSize = SizeConfig.fontSize('body');
    final iconSize = SizeConfig.scaledIconSize(24);
    
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              Icons.close,
              size: iconSize,
              color: BrowserColors.getPrimaryTextColor(isDarkMode),
            ),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                context.l10n.bookmarks,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.bold,
                  color: BrowserColors.getPrimaryTextColor(isDarkMode),
                ),
              ),
            ),
          ),
          TextButton(
            onPressed: onToggleEditMode,
            child: Text(
              isEditMode ? context.l10n.done : context.l10n.edit, 
              style: TextStyle(
                fontSize: buttonFontSize,
                color: iconColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
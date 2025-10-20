import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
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
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              Icons.close, 
              color: BrowserColors.getPrimaryTextColor(isDarkMode),
            ),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Text(
              context.l10n.bookmarks,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: BrowserColors.getPrimaryTextColor(isDarkMode),
              ),
            ),
          ),
          TextButton(
            onPressed: onToggleEditMode,
            child: Text(
              isEditMode ? context.l10n.done : context.l10n.edit, 
              style: TextStyle(
                color: iconColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
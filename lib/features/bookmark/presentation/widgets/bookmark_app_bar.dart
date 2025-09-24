import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';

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
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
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
              'Bookmarks',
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
              isEditMode ? "Done" : "Edit", 
              style: TextStyle(
                color: BrowserColors.getAccentColor(isDarkMode),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
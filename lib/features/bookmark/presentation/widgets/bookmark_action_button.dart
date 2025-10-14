import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:provider/provider.dart';

class BookmarkActionButton extends StatelessWidget {
  final String text;
  final bool isDestructive;
  final VoidCallback onTap;

  const BookmarkActionButton({
    super.key,
    required this.text,
    this.isDestructive = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: BrowserColors.getCardColor(isDarkMode),
          foregroundColor: isDestructive 
              ? BrowserColors.darkError 
              : iconColor,
          padding: const EdgeInsets.symmetric(vertical: 14),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            
          ),
        ),
        onPressed: onTap,
        child: Text(
          text, 
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
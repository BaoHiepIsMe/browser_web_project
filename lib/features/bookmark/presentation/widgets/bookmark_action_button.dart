import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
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
    // Initialize SizeConfig for responsive sizing
    SizeConfig.init(context);
    
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    
    // Responsive values
    final verticalMargin = SizeConfig.heightPercent(0.7);
    final horizontalMargin = SizeConfig.padding;
    final verticalPadding = SizeConfig.heightPercent(1.6);
    final borderRadius = SizeConfig.borderRadius;
    final fontSize = SizeConfig.fontSize('body');
    
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(
        vertical: verticalMargin,
        horizontal: horizontalMargin,
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: BrowserColors.getCardColor(isDarkMode),
          foregroundColor: isDestructive 
              ? BrowserColors.darkError 
              : iconColor,
          padding: EdgeInsets.symmetric(vertical: verticalPadding),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            
          ),
        ),
        onPressed: onTap,
        child: Text(
          text, 
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: fontSize,
          ),
        ),
      ),
    );
  }
}
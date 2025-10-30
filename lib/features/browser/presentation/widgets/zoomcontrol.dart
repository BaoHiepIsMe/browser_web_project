import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/theme/app_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:provider/provider.dart';

class ZoomControls extends StatelessWidget {
  final double zoomLevel;
  final Function(double) onZoomChanged;
  final VoidCallback onZoomOut;
  final VoidCallback onZoomIn;

  const ZoomControls({
    super.key,
    required this.zoomLevel,
    required this.onZoomChanged,
    required this.onZoomOut,
    required this.onZoomIn,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); //  Initialize responsive
    
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    final backgroundColor = themeProvider.getZoomControlColor(isDarkMode);
    
    return Positioned(
      left: 1,
      right: 1,
      bottom: 0,
      child: Container(
        // padding: EdgeInsets.all(SizeConfig.padding), //  Responsive padding
        decoration: BoxDecoration(
          color: backgroundColor,
        ),
        child: Row(
          children: [
            IconButton(
              icon: Icon(
                Icons.zoom_out,
                color: iconColor,
                size: SizeConfig.scaledIconSize(24), //  Responsive icon size
              ),
              onPressed: onZoomOut,
            ),
            Expanded(
              child: Slider(
                activeColor: iconColor,
                inactiveColor: BrowserColors.getAccentColor(isDarkMode).withOpacity(0.3),
                thumbColor: AppColors.grey100,
                value: zoomLevel,
                min: 0.50,
                max: 1.0,
                onChanged: onZoomChanged,
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.zoom_in,
                color: iconColor,
                size: SizeConfig.scaledIconSize(24), //  Responsive icon size
              ),
              onPressed: onZoomIn,
            ),
          ],
        ),
      ),
    );
  }
}

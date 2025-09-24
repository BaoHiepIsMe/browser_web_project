import 'package:browser_web_project/core/theme/app_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';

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
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Positioned(
      left: 1,
      right: 1,
      bottom: 0,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: BrowserColors.getScaffoldBackground(isDarkMode),
          
        ),
        child: Row(
          children: [
            IconButton(
              icon: Icon(
                Icons.zoom_out,
                color: BrowserColors.getAccentColor(isDarkMode),
              ),
              onPressed: onZoomOut,
            ),
            Expanded(
              child: Slider(
                activeColor: BrowserColors.getAccentColor(isDarkMode),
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
                color: BrowserColors.getAccentColor(isDarkMode),
              ),
              onPressed: onZoomIn,
            ),
          ],
        ),
      ),
    );
  }
}

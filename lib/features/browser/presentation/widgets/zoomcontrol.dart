import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/theme/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:provider/provider.dart';

class ZoomControls extends StatelessWidget {
  final double zoomLevel;
  final Function(double) onZoomChanged;
  final VoidCallback onZoomOut;
  final VoidCallback onZoomIn;
  final Axis axis;

  const ZoomControls({
    super.key,
    required this.zoomLevel,
    required this.onZoomChanged,
    required this.onZoomOut,
    required this.onZoomIn,
    this.axis = Axis.horizontal,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); //  Initialize responsive

    final themeProvider = Provider.of<AppThemeProvider>(context);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    final backgroundColor = themeProvider.getZoomControlColor(isDarkMode);

    final isVertical = axis == Axis.vertical;

    final zoomOutButton = IconButton(
      icon: Icon(
        Icons.zoom_out,
        color: zoomLevel <= 0.50 ? iconColor.withOpacity(0.3) : iconColor,
        size: SizeConfig.scaledIconSize(24),
      ),
      onPressed: zoomLevel <= 0.50 ? null : onZoomOut,
    );

    final slider = Slider(
      activeColor: iconColor,
      inactiveColor: BrowserColors.getAccentColor(isDarkMode).withOpacity(0.3),
      thumbColor: AppColors.grey100,
      value: zoomLevel,
      min: 0.50,
      max: 1.0,
      onChanged: onZoomChanged,
    );

    final zoomInButton = IconButton(
      icon: Icon(
        Icons.zoom_in,
        color: zoomLevel >= 1.0 ? iconColor.withOpacity(0.3) : iconColor,
        size: SizeConfig.scaledIconSize(24),
      ),
      onPressed: zoomLevel >= 1.0 ? null : onZoomIn,
    );

    if (isVertical) {
      return Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(SizeConfig.borderRadius * 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            zoomInButton,
            Expanded(
              child: RotatedBox(
                quarterTurns: 3,
                child: slider,
              ),
            ),
            zoomOutButton,
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(color: backgroundColor),
      child: Row(
        children: [
          zoomOutButton,
          Expanded(child: slider),
          zoomInButton,
        ],
      ),
    );
  }
}

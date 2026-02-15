import 'dart:async';
import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:flutter/material.dart';

import 'package:browser_web_project/features/browser/services/toolbar_settings_service.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:provider/provider.dart';

class FullscreenButton extends StatefulWidget {
  final bool isFullScreen;
  final VoidCallback onPressed;

  const FullscreenButton({
    super.key,
    required this.isFullScreen,
    required this.onPressed,
  });

  @override
  State<FullscreenButton> createState() => _FullscreenButtonState();
}

class _FullscreenButtonState extends State<FullscreenButton> {
  bool hideButton = false;
  bool smallerButton = true;
  bool placeAtTop = false;
  bool placeOnLeft = false;
  StreamSubscription<Map<String, bool>>? _settingsSubscription;

  // Drag state
  Offset _dragOffset = Offset.zero;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
    _settingsSubscription = ToolbarSettingsService.instance.settingsStream
        .listen((settings) {
          if (mounted) {
            setState(() {
              hideButton = settings['hideFullScreenButton'] ?? false;
              smallerButton = settings['smallerFullScreenButton'] ?? true;
              placeAtTop = settings['placeAtTheTop'] ?? false;
              placeOnLeft = settings['placeOnTheLeft'] ?? false;
            });
          }
        });
  }

  @override
  void dispose() {
    _settingsSubscription?.cancel();
    super.dispose();
  }

  Future<void> _loadSettings() async {
    final settings = await ToolbarSettingsService.instance.getAllSettings();
    if (mounted) {
      setState(() {
        hideButton = settings['hideFullScreenButton'] ?? false;
        smallerButton = settings['smallerFullScreenButton'] ?? true;
        placeAtTop = settings['placeAtTheTop'] ?? false;
        placeOnLeft = settings['placeOnTheLeft'] ?? false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // ✅ Initialize responsive

    final themeProvider = Provider.of<AppThemeProvider>(context);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);

    // Don't show button if hidden
    if (hideButton) {
      return const SizedBox.shrink();
    }

    // Calculate position based on settings
    double? top, bottom, left, right;

    if (placeAtTop) {
      top = SizeConfig.padding; // ✅ Responsive top position
      bottom = null;
    } else {
      bottom = SizeConfig.heightPercent(
        12,
      ); // ✅ Responsive bottom position (12% from bottom)
      top = null;
    }

    if (placeOnLeft) {
      left = SizeConfig.padding;
      right = null;
    } else {
      right = SizeConfig.padding; // ✅ Responsive right position
      left = null;
    }

    // Button size based on settings
    double iconSize =
        smallerButton
            ? SizeConfig.scaledIconSize(20)
            : SizeConfig.scaledIconSize(24); // ✅ Responsive icon size

    return Positioned(
      top: top != null ? top + _dragOffset.dy : null,
      bottom: bottom != null ? bottom - _dragOffset.dy : null,
      left: left != null ? left + _dragOffset.dx : null,
      right: right != null ? right - _dragOffset.dx : null,
      child: GestureDetector(
        onPanStart: (_) {
          setState(() => _isDragging = true);
        },
        onPanUpdate: (details) {
          setState(() {
            _dragOffset += details.delta;
          });
        },
        onPanEnd: (_) {
          setState(() => _isDragging = false);
        },
        child: AnimatedScale(
          scale: _isDragging ? 1.15 : 1.0,
          duration: const Duration(milliseconds: 150),
          child: FloatingActionButton(
            backgroundColor: themeProvider.getFloatingActionButtonColor(isDarkMode),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100),
              side: BorderSide(
                color: themeProvider.getFloatingActionButtonColor(isDarkMode),
                width: 0.8,
              ),
            ),
            elevation: _isDragging ? 8 : (isDarkMode ? 4 : 2),
            mini: smallerButton,
            onPressed: widget.onPressed,
            child: Icon(
              widget.isFullScreen ? Icons.fullscreen_exit : Icons.fullscreen,
              color: iconColor,
              size: iconSize,
            ),
          ),
        ),
      ),
    );
  }
}

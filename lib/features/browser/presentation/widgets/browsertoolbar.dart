import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:provider/provider.dart';
import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/features/browser/services/toolbar_settings_service.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/device_selector.dart';

class BrowserToolbar extends StatefulWidget {
  final InAppWebViewController? webViewController;
  final VoidCallback onHome;
  final VoidCallback onBookmarks;
  final VoidCallback? onHistory;
  final VoidCallback onReload;
  final VoidCallback? onDesktopView;
  final VoidCallback onBack;
  final VoidCallback onForward;
  final VoidCallback? onShare;
  final VoidCallback onMore;
  final VoidCallback onSettings;
  final VoidCallback onTabs;
  final VoidCallback onDownloads;
  final DeviceType? currentDeviceType;
  final Axis axis;

  const BrowserToolbar({
    super.key,
    required this.webViewController,
    required this.onHome,
    required this.onBookmarks,
    this.onHistory,
    required this.onReload,
    this.onDesktopView,
    required this.onBack,
    required this.onForward,
    this.onShare,
    required this.onMore,
    required this.onSettings,
    required this.onTabs,
    required this.onDownloads,
    this.currentDeviceType,
    this.axis = Axis.horizontal,
  });

  @override
  State<BrowserToolbar> createState() => _BrowserToolbarState();
}

class _BrowserToolbarState extends State<BrowserToolbar> {
  Map<String, bool> toolbarSettings = {};
  bool isLoading = true;
  StreamSubscription<Map<String, bool>>? _settingsSubscription;

  @override
  void initState() {
    super.initState();
    _loadToolbarSettings();
    _listenToSettingsChanges();
  }

  @override
  void dispose() {
    _settingsSubscription?.cancel();
    super.dispose();
  }

  Future<void> _loadToolbarSettings() async {
    final settings = await ToolbarSettingsService.instance.getAllSettings();
    if (mounted) {
      setState(() {
        toolbarSettings = settings;
        isLoading = false;
      });
    }
  }

  void _listenToSettingsChanges() {
    _settingsSubscription = ToolbarSettingsService.instance.settingsStream.listen(
      (newSettings) {
        if (mounted) {
          setState(() {
            toolbarSettings = newSettings;
          });
          print('🔄 Toolbar updated with new settings: $newSettings');
        }
      },
      onError: (error) {
        print('❌ Error listening to toolbar settings: $error');
      },
    );
  }

  void refreshSettings() {
    _loadToolbarSettings();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // ✅ Initialize responsive
    
    if (isLoading) {
      return SizedBox(
        height: widget.axis == Axis.horizontal ? SizeConfig.buttonHeight * 0.75 : null,
        width: widget.axis == Axis.vertical ? SizeConfig.buttonHeight * 0.75 : null,
        child: const Center(child: CircularProgressIndicator()),
      );
    }
    



    return LayoutBuilder(
      builder: (context, constraints) {
        final totalButtons = _getTotalVisibleButtons();
        
        if (widget.axis == Axis.vertical) {
          // Vertical layout for landscape mode
          return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: _buildButtonsForScrollView(),
            ),
          );
        }

        if (totalButtons > 10) {
          // Nếu có quá nhiều button, sử dụng SingleChildScrollView
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _buildButtonsForScrollView(),
            ),
          );
        } else {
          // Nếu số lượng button vừa phải, sử dụng Row với spacing phù hợp
          return Row(
            mainAxisAlignment: totalButtons <= 8 
                ? MainAxisAlignment.spaceEvenly 
                : MainAxisAlignment.spaceAround,
            children: _buildButtonsForRow(),
          );
        }
      },
    );
  }

  Widget _buildToolbarButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onPressed,
    bool useExpanded = true,
  }) {
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    
    // Tính toán số lượng button hiển thị để điều chỉnh kích thước
    final totalButtons = _getTotalVisibleButtons();
    final iconSize = _calculateIconSize(totalButtons);
    final buttonWidth = _calculateButtonWidth(totalButtons);
    
    final iconButton = IconButton(
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
      iconSize: iconSize,
      icon: Icon(icon, color: iconColor),
      onPressed: onPressed,
      splashRadius: iconSize * 0.6, // ✅ Responsive splash radius
    );
    
    if (buttonWidth != null || !useExpanded) {
      return SizedBox(
        width: buttonWidth ?? SizeConfig.buttonHeight * 0.75, // ✅ Compact width
        height: SizeConfig.buttonHeight * 0.75, // ✅ Compact toolbar height
        child: iconButton,
      );
    } else {
      return Expanded(
        child: SizedBox(
          height: SizeConfig.buttonHeight * 0.75, // ✅ Compact toolbar height
          child: iconButton,
        ),
      );
    }
  }

  // Tính số lượng button hiển thị
  int _getTotalVisibleButtons() {
    if (isLoading) return 8; // Giá trị mặc định khi đang load
    
    int count = 4; // Các button bắt buộc: back, forward, more, settings, tabs
    if (toolbarSettings['showHome'] == true) count++;
    if (toolbarSettings['showBookmarks'] == true) count++;
    if (toolbarSettings['showHistory'] == true && widget.onHistory != null) count++;
    if (toolbarSettings['showReload'] == true) count++;
    if (toolbarSettings['showDesktopView'] == true && widget.onDesktopView != null) count++;
    if (toolbarSettings['showShare'] == true && widget.onShare != null) count++;
    if (toolbarSettings['showDownloads'] == true) count++;
    return count;
  }

  // Tính kích thước icon dựa trên số lượng button
  double _calculateIconSize(int buttonCount) {
    if (buttonCount <= 8) return SizeConfig.scaledIconSize(24);
    if (buttonCount <= 10) return SizeConfig.scaledIconSize(22);
    if (buttonCount <= 12) return SizeConfig.scaledIconSize(20);
    return SizeConfig.scaledIconSize(18);
  }

  // Tính chiều rộng button dựa trên số lượng
  double? _calculateButtonWidth(int buttonCount) {
    if (buttonCount > 10) {
      return SizeConfig.widthPercent(8); // ✅ Responsive width (8% of screen width)
    }
    return null; // Sử dụng Expanded để tự động điều chỉnh
  }

  // Build buttons cho ScrollView (không sử dụng Expanded)
  List<Widget> _buildButtonsForScrollView() {
    final List<Widget> buttons = [];
    
    if (toolbarSettings['showHome'] == true) {
      buttons.add(_buildToolbarButton(context, icon: Icons.home_outlined, onPressed: widget.onHome, useExpanded: false));
    }
    if (toolbarSettings['showBookmarks'] == true) {
      buttons.add(_buildToolbarButton(context, icon: Icons.bookmark_border, onPressed: widget.onBookmarks, useExpanded: false));
    }
    if (toolbarSettings['showHistory'] == true) {
      buttons.add(_buildToolbarButton(context, icon: Icons.history, onPressed: widget.onHistory!, useExpanded: false));
    }
    if (toolbarSettings['showReload'] == true) {
      buttons.add(_buildToolbarButton(context, icon: Icons.refresh, onPressed: widget.onReload, useExpanded: false));
    }
    if (toolbarSettings['showDesktopView'] == true && widget.onDesktopView != null) {
      final icon = widget.currentDeviceType == DeviceType.mobile 
          ? Icons.phone_android 
          : Icons.desktop_windows;
      buttons.add(_buildToolbarButton(context, icon: icon, onPressed: widget.onDesktopView!, useExpanded: false));
    }
    buttons.add(_buildToolbarButton(context, icon: Icons.arrow_back_ios, onPressed: widget.onBack, useExpanded: false));
    buttons.add(_buildToolbarButton(context, icon: Icons.arrow_forward_ios, onPressed: widget.onForward, useExpanded: false));
    
    if (toolbarSettings['showShare'] == true && widget.onShare != null) {
      buttons.add(_buildToolbarButton(context, icon: Icons.share, onPressed: widget.onShare!, useExpanded: false));
    }
    buttons.add(_buildToolbarButton(context, icon: Icons.more_horiz, onPressed: widget.onMore, useExpanded: false));
    buttons.add(_buildToolbarButton(context, icon: Icons.settings_outlined, onPressed: widget.onSettings, useExpanded: false));
    buttons.add(_buildToolbarButton(context, icon: Icons.grid_view, onPressed: widget.onTabs, useExpanded: false));
    
    if (toolbarSettings['showDownloads'] == true) {
      buttons.add(_buildToolbarButton(context, icon: Icons.download_outlined, onPressed: widget.onDownloads, useExpanded: false));
    }

    return buttons;
  }

  // Build buttons cho Row (sử dụng Expanded)
  List<Widget> _buildButtonsForRow() {
    final List<Widget> buttons = [];
    
    if (toolbarSettings['showHome'] == true) {
      buttons.add(_buildToolbarButton(context, icon: Icons.home_outlined, onPressed: widget.onHome, useExpanded: true));
    }
    if (toolbarSettings['showBookmarks'] == true) {
      buttons.add(_buildToolbarButton(context, icon: Icons.bookmark_border, onPressed: widget.onBookmarks, useExpanded: true));
    }
    if (toolbarSettings['showHistory'] == true) {
      buttons.add(_buildToolbarButton(context, icon: Icons.history, onPressed: widget.onHistory!, useExpanded: true));
    }
    if (toolbarSettings['showReload'] == true) {
      buttons.add(_buildToolbarButton(context, icon: Icons.refresh, onPressed: widget.onReload, useExpanded: true));
    }
    if (toolbarSettings['showDesktopView'] == true && widget.onDesktopView != null) {
      final icon = widget.currentDeviceType == DeviceType.mobile 
          ? Icons.phone_android
          : Icons.desktop_windows;
      buttons.add(_buildToolbarButton(context, icon: icon, onPressed: widget.onDesktopView!, useExpanded: true));
    }
    buttons.add(_buildToolbarButton(context, icon: Icons.arrow_back_ios, onPressed: widget.onBack, useExpanded: true));
    buttons.add(_buildToolbarButton(context, icon: Icons.arrow_forward_ios, onPressed: widget.onForward, useExpanded: true));
    
    if (toolbarSettings['showShare'] == true && widget.onShare != null) {
      buttons.add(_buildToolbarButton(context, icon: Icons.share, onPressed: widget.onShare!, useExpanded: true));
    }
    buttons.add(_buildToolbarButton(context, icon: Icons.more_horiz, onPressed: widget.onMore, useExpanded: true));
    buttons.add(_buildToolbarButton(context, icon: Icons.settings_outlined, onPressed: widget.onSettings, useExpanded: true));
    buttons.add(_buildToolbarButton(context, icon: Icons.grid_view, onPressed: widget.onTabs, useExpanded: true));
    
    if (toolbarSettings['showDownloads'] == true) {
      buttons.add(_buildToolbarButton(context, icon: Icons.download_outlined, onPressed: widget.onDownloads, useExpanded: true));
    }

    return buttons;
  }
}

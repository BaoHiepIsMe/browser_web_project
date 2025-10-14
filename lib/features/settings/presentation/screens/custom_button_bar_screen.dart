import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/features/browser/services/toolbar_settings_service.dart';
import 'package:provider/provider.dart';

class CustomButtonBarScreen extends StatefulWidget {
  const CustomButtonBarScreen({super.key});

  @override
  State<CustomButtonBarScreen> createState() => _CustomButtonBarScreenState();
}

class _CustomButtonBarScreenState extends State<CustomButtonBarScreen> {
  // Navigation bar button states
  bool showHomeButton = true;
  bool showBookmarksButton = true;
  bool showHistoryButton = true;
  bool showReloadButton = true;
  bool showDesktopWebsiteButton = true;
  bool showShareButton = true;
  bool showDownloadsButton = true;

  // Full screen button states
  bool hideFullScreenButton = false;
  bool smallerFullScreenButton = true;
  bool placeAtTheTop = false;
  bool placeOnTheLeft = false;

  // Portrait mode settings
  bool swapBarPositions = false;
  bool showAddressBar = true;
  bool showZoomBar = true;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final settings = await ToolbarSettingsService.instance.getAllSettings();
    if (mounted) {
      setState(() {
        showHomeButton = settings['showHome'] ?? true;
        showBookmarksButton = settings['showBookmarks'] ?? true;
        showHistoryButton = settings['showHistory'] ?? true;
        showReloadButton = settings['showReload'] ?? true;
        showDesktopWebsiteButton = settings['showDesktopView'] ?? true;
        showShareButton = settings['showShare'] ?? true;
        showDownloadsButton = settings['showDownloads'] ?? true;
        hideFullScreenButton = settings['hideFullScreenButton'] ?? false;
        smallerFullScreenButton = settings['smallerFullScreenButton'] ?? true;
        placeAtTheTop = settings['placeAtTheTop'] ?? false;
        placeOnTheLeft = settings['placeOnTheLeft'] ?? false;
        swapBarPositions = settings['swapBarPositions'] ?? false;
        showAddressBar = settings['showAddressBar'] ?? true;
        showZoomBar = settings['showZoomBar'] ?? true;
        isLoading = false;
      });
    }
  }



  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);

    return Scaffold(
      backgroundColor: BrowserColors.getScaffoldBackground(isDarkMode),
      appBar: AppBar(
        backgroundColor: BrowserColors.getSurfaceColor(isDarkMode),
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: iconColor,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Customize Bars & Buttons',
          style: TextStyle(
            color: BrowserColors.getPrimaryTextColor(isDarkMode),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      body: isLoading 
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Navigation Bar Buttons Section
            _buildSectionHeader('NAVIGATION BAR BUTTONS', isDarkMode),
            const SizedBox(height: 16),

            _buildToggleItem(
              icon: Icons.home,
              title: 'Show Home Button',
              value: showHomeButton,
              onChanged: (value) async {
                setState(() => showHomeButton = value);
                await ToolbarSettingsService.instance.setShowHome(value);
              },
              isDarkMode: isDarkMode,
            ),

            _buildToggleItem(
              icon: Icons.bookmark,
              title: 'Show Bookmarks Button',
              value: showBookmarksButton,
              onChanged: (value) async {
                setState(() => showBookmarksButton = value);
                await ToolbarSettingsService.instance.setShowBookmarks(value);
              },
              isDarkMode: isDarkMode,
            ),

            _buildToggleItem(
              icon: Icons.history,
              title: 'Show History Button',
              value: showHistoryButton,
              onChanged: (value) async {
                setState(() => showHistoryButton = value);
                await ToolbarSettingsService.instance.setShowHistory(value);
              },
              isDarkMode: isDarkMode,
            ),

            _buildToggleItem(
              icon: Icons.refresh,
              title: 'Show Reload Button',
              value: showReloadButton,
              onChanged: (value) async {
                setState(() => showReloadButton = value);
                await ToolbarSettingsService.instance.setShowReload(value);
              },
              isDarkMode: isDarkMode,
            ),

            _buildToggleItem(
              icon: Icons.computer,
              title: 'Show Desktop Website Button',
              value: showDesktopWebsiteButton,
              onChanged: (value) async {
                setState(() => showDesktopWebsiteButton = value);
                await ToolbarSettingsService.instance.setShowDesktopView(value);
              },
              isDarkMode: isDarkMode,
            ),

            _buildToggleItem(
              icon: Icons.share,
              title: 'Show Share Button',
              value: showShareButton,
              onChanged: (value) async {
                setState(() => showShareButton = value);
                await ToolbarSettingsService.instance.setShowShare(value);
              },
              isDarkMode: isDarkMode,
            ),

            _buildToggleItem(
              icon: Icons.download,
              title: 'Show Downloads Button',
              value: showDownloadsButton,
              onChanged: (value) async {
                setState(() => showDownloadsButton = value);
                await ToolbarSettingsService.instance.setShowDownloads(value);
              },
              isDarkMode: isDarkMode,
            ),

            const SizedBox(height: 24),

            // Description text
            Text(
              'When hidden, the buttons appear in the options menu instead.',
              style: TextStyle(
                color: BrowserColors.getSecondaryTextColor(isDarkMode),
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 32),

            // Full Screen Button Section
            _buildSectionHeader('FULL SCREEN BUTTON', isDarkMode),
            const SizedBox(height: 16),

            _buildToggleItem(
              icon: Icons.fullscreen_exit,
              title: 'Hide Full Screen Button',
              value: hideFullScreenButton,
              onChanged: (value) async {
                setState(() => hideFullScreenButton = value);
                await ToolbarSettingsService.instance.setHideFullScreenButton(value);
              },
              isDarkMode: isDarkMode,
            ),

            _buildToggleItem(
              icon: Icons.crop_free,
              title: 'Smaller Full Screen Button',
              value: smallerFullScreenButton,
              onChanged: (value) async {
                setState(() => smallerFullScreenButton = value);
                await ToolbarSettingsService.instance.setSmallerFullScreenButton(value);
              },
              isDarkMode: isDarkMode,
            ),

            _buildToggleItem(
              icon: Icons.vertical_align_top,
              title: 'Place At The Top',
              value: placeAtTheTop,
              onChanged: (value) async {
                setState(() => placeAtTheTop = value);
                await ToolbarSettingsService.instance.setPlaceAtTheTop(value);
              },
              isDarkMode: isDarkMode,
            ),

            _buildToggleItem(
              icon: Icons.keyboard_arrow_left,
              title: 'Place On The Left',
              value: placeOnTheLeft,
              onChanged: (value) async {
                setState(() => placeOnTheLeft = value);
                await ToolbarSettingsService.instance.setPlaceOnTheLeft(value);
              },
              isDarkMode: isDarkMode,
            ),

            const SizedBox(height: 32),

            // Portrait Mode Section
            _buildSectionHeader('PORTRAIT MODE', isDarkMode),
            const SizedBox(height: 16),

            _buildToggleItem(
              icon: Icons.swap_vert,
              title: 'Swap Bar Positions',
              value: swapBarPositions,
              onChanged: (value) async {
                setState(() => swapBarPositions = value);
                await ToolbarSettingsService.instance.setSwapBarPositions(value);
              },
              isDarkMode: isDarkMode,
            ),

            _buildToggleItem(
              icon: Icons.web,
              title: 'Show Address Bar',
              value: showAddressBar,
              onChanged: (value) async {
                setState(() => showAddressBar = value);
                await ToolbarSettingsService.instance.setShowAddressBar(value);
              },
              isDarkMode: isDarkMode,
            ),

            _buildToggleItem(
              icon: Icons.zoom_in,
              title: 'Show Zoom Bar',
              value: showZoomBar,
              onChanged: (value) async {
                setState(() => showZoomBar = value);
                await ToolbarSettingsService.instance.setShowZoomBar(value);
              },
              isDarkMode: isDarkMode,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isDarkMode) {
    return Text(
      title,
      style: TextStyle(
        color: BrowserColors.getSecondaryTextColor(isDarkMode),
        fontSize: 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildToggleItem({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
    required bool isDarkMode,
  }) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: BrowserColors.getCardColor(isDarkMode),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: BrowserColors.getBorderColor(isDarkMode),
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: iconColor,
            size: 24,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: BrowserColors.getPrimaryTextColor(isDarkMode),
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: iconColor,
            inactiveThumbColor: BrowserColors.getSecondaryTextColor(isDarkMode),
            inactiveTrackColor: BrowserColors.getBorderColor(isDarkMode),
          ),
        ],
      ),
    );
  }
}
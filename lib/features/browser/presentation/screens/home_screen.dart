// Dart
import 'dart:async';
import 'dart:typed_data';

// Flutter
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// External packages
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:provider/provider.dart';

// Core
import 'package:browser_web_project/core/providers/language_provider.dart';
import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:browser_web_project/core/services/desktop_website_service.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';

// Features - Browser
import 'package:browser_web_project/features/browser/presentation/helpers/browser_helpers.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/browserwebview.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/browsersearchbar.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/browsertoolbar.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/device_selector.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/fullscreen_button.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/searchsuggestion.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/zoomcontrol.dart';
import 'package:browser_web_project/features/browser/services/app_state_service.dart';
import 'package:browser_web_project/features/browser/services/toolbar_settings_service.dart';

// Features - Container Tab
import 'package:browser_web_project/features/container_tab/presentation/cubits/tab_cubit.dart';

// Features - Download
import 'package:browser_web_project/features/download/di/download_dependency_injection.dart';
import 'package:browser_web_project/features/download/integration/browser_download_integration.dart';

// Features - History
import 'package:browser_web_project/features/history/domain/entities/history_entity.dart';
import 'package:browser_web_project/features/history/presentation/cubits/history_cubit.dart';

// Features - Settings
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/presentation/cubits/search_engine_cubit.dart';

// Rating
import 'package:browser_web_project/core/extensions/rating_app_controller.dart';

class HomeScreen extends StatefulWidget {
  final String url;

  const HomeScreen({super.key, required this.url});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  // Core state
  DeviceType currentDeviceType = DeviceType.mobile;
  InAppWebViewController? webViewController;
  final TextEditingController _textController = TextEditingController();
  final GlobalKey _searchBarKey = GlobalKey();

  DateTime? _lastBackPressed;

  // UI state
  double _suggestionsTop = 0;
  double zoomLevel = 1.0;
  bool isFullScreen = false;
  int progress = 0;
  List<String> searchSuggestions = [];
  bool isTyping = false;
  bool isSearchFocused = false;
  String currentTitle = '';
  String currentUrl = '';
  String? _savedUrlToLoad;
  bool _isStateRestored = false;

  // Portrait mode settings
  bool _showAddressBar = true;
  bool _showZoomBar = true;
  bool _swapBarPositions = false;

  // Language settings
  String? _currentLanguageCode;

  StreamSubscription? _homepageSub;
  StreamSubscription<Map<String, bool>>? _settingsSubscription;

  // Getters
  String get currentTabId =>
      context.read<TabCubit>().currentTabId?.toString() ?? 'default';
  int? get tabId => context.read<TabCubit>().currentTabId;

  late TabCubit _tabCubit;
  RateAppController? _rateAppController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _tabCubit = context.read<TabCubit>();

    // debugPrint(" Restored tab $currentTabId state → url: ${_textController.text}");
    _restoreSavedState();
    _loadPortraitSettings();
    _initRatingIfNeeded();

    // Initialize current language
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final languageProvider = context.read<LanguageProvider>();
        _currentLanguageCode = languageProvider.currentLocale.languageCode;
      }
    });

    // Listen for desktop website preference changes
    DesktopWebsiteService.addListener(_onDesktopWebsitePreferenceChanged);

    // Listen for portrait mode settings changes
    _settingsSubscription = ToolbarSettingsService.instance.settingsStream
        .listen((settings) {
          if (mounted) {
            setState(() {
              _showAddressBar = settings['showAddressBar'] ?? true;
              _showZoomBar = settings['showZoomBar'] ?? true;
              _swapBarPositions = settings['swapBarPositions'] ?? false;
            });
          }
        });
  }

  @override
  void dispose() {
    _homepageSub?.cancel();
    _settingsSubscription?.cancel();
    _textController.dispose();
    _tabCubit.clearCurrentTab();

    // Fire-and-forget async call
    LifecycleHelper.handleTabSavingOnExit(_tabCubit).catchError((error) {
      debugPrint('Error during tab saving on exit: $error');
    });

    DesktopWebsiteService.removeListener(_onDesktopWebsitePreferenceChanged);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      // debugPrint(" App is going to background — saving tabs...");
      await LifecycleHelper.handleTabSavingOnExit(_tabCubit);
    }
  }

  /// Handle desktop website preference changes
  void _onDesktopWebsitePreferenceChanged(bool enabled) {
    // Update currentDeviceType based on desktop website preference
    setState(() {
      currentDeviceType = enabled ? DeviceType.desktop : DeviceType.mobile;
    });

    // Save the device type state
    AppStateService.saveTabState(currentTabId, deviceType: currentDeviceType);

    // Apply the preference and reload webview
    applyDesktopWebsitePreference();

    // Reload webViewController to apply new settings
    webViewController?.reload();

    // debugPrint(" Desktop website preference changed: $enabled → currentDeviceType: ${currentDeviceType.name} → WebView reloaded");
  }

  /// Handle language changes and reload page
  Future<void> _onLanguageChanged(String newLanguageCode) async {
    if (_currentLanguageCode != newLanguageCode && webViewController != null) {
      _currentLanguageCode = newLanguageCode;
      await LifecycleHelper.handleLanguageChange(
        webViewController: webViewController,
        context: context,
        newLanguageCode: newLanguageCode,
      );
    }
  }

  // Portrait mode settings management
  Future<void> _loadPortraitSettings() async {
    final settings = await StateHelper.loadPortraitSettings();
    if (mounted) {
      setState(() {
        _showAddressBar = settings['showAddressBar'] ?? true;
        _showZoomBar = settings['showZoomBar'] ?? true;
        _swapBarPositions = settings['swapBarPositions'] ?? false;
      });
    }
  }

  /// Kiểm tra và hiển thị rating popup khi user mở app lần thứ 2
  Future<void> _initRatingIfNeeded() async {
    final shouldShow = await RateAppController.shouldShowRating();
    if (!shouldShow || !mounted) return;

    _rateAppController = RateAppController(context);
    await _rateAppController!.initRateApp();

    if (!mounted) return;

    // Delay một chút để màn hình load xong rồi mới show popup
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;
    await _rateAppController!.showRateDialog();
  }

  Future<void> _restoreSavedState() async {
    try {
      final tabCubit = context.read<TabCubit>();
      final result = await LifecycleHelper.restoreSavedState(
        tabCubit: tabCubit,
        defaultUrl: widget.url,
      );

      setState(() {
        _textController.text = result['url'];
        _savedUrlToLoad = result['url'];
        _isStateRestored = result['isRestored'];
      });

      if (webViewController != null && result['url'] != widget.url) {
        webViewController!.loadUrl(
          urlRequest: URLRequest(url: WebUri(result['url'])),
        );
      }
    } catch (e) {
      debugPrint("⚠ Error restoring tabs: $e");
      setState(() {
        _isStateRestored = true;
        _textController.text = widget.url;
        _savedUrlToLoad = widget.url;
      });
    }
  }

  // Device management
  void _switchDeviceView(DeviceType deviceType) {
    setState(() {
      currentDeviceType = deviceType;
    });

    StateHelper.saveTabState(tabId: currentTabId, deviceType: deviceType);

    // Update desktop website preference to match device type
    StateHelper.updateDesktopWebsitePreference(deviceType);

    switch (deviceType) {
      case DeviceType.mobile:
        _applyMobileSettings();
        break;
      case DeviceType.desktop:
        _applyDesktopSettings();
        break;
    }

    // Reload webViewController to apply new device settings
    webViewController?.reload();

    // debugPrint(" Tab $currentTabId device switched to: ${deviceType.name} → desktop preference updated → WebView reloaded");
  }

  void _applyMobileSettings() {
    WebViewHelper.applyMobileSettings(webViewController, zoomLevel);
  }

  void _applyDesktopSettings() {
    WebViewHelper.applyDesktopSettings(webViewController, zoomLevel);
  }

  /// Apply desktop website preference immediately
  Future<void> applyDesktopWebsitePreference() async {
    if (webViewController != null) {
      // Apply settings based on currentDeviceType (which is now synced with desktop website preference)
      switch (currentDeviceType) {
        case DeviceType.mobile:
          _applyMobileSettings();
          break;
        case DeviceType.desktop:
          _applyDesktopSettings();
          break;
      }

      // Reload webViewController to ensure settings take effect
      await webViewController!.reload();

      debugPrint(
        " Applied settings for currentDeviceType: ${currentDeviceType.name} → WebView reloaded",
      );
    }
  }

  // Search and navigation

  void _goToUrl() {
    String input = _textController.text.trim();
    _navigateToUrl(input);
  }

  void _navigateToUrl(String input) {
    // Lấy engine hiện tại từ SearchEngineCubit
    final searchEngineCubit = context.read<SearchEngineCubit>();
    final currentEngine = searchEngineCubit.state.currentEngine;

    // Nếu chưa có engine thì dùng Google mặc định
    final engineName =
        (currentEngine?.name.isNotEmpty ?? false)
            ? currentEngine!.name
            : "google";

    final finalUrl = SearchHelper.getNavigationUrl(input, engineName);

    _textController.text = input;
    NavigationHelper.navigateToUrl(webViewController, finalUrl);
    StateHelper.saveTabState(tabId: currentTabId, url: finalUrl);

    setState(() {
      isTyping = false;
      searchSuggestions = [];
      isSearchFocused = false;
    });
    UIHelper.unfocusKeyboard(context);

    // debugPrint(" Navigating to: $finalUrl");
  }

  void navigateToUrl(String url) {
    _navigateToUrl(url);
  }

  // Zoom controls
  void _zoomWeb() {
    ZoomHelper.applyZoom(webViewController, zoomLevel);
    StateHelper.saveTabState(tabId: currentTabId, zoomLevel: zoomLevel);
  }

  void _handleZoomOut() {
    final newZoom = ZoomHelper.zoomOut(zoomLevel);
    setState(() => zoomLevel = newZoom);
    _zoomWeb();
  }

  void _handleZoomIn() {
    final newZoom = ZoomHelper.zoomIn(zoomLevel);
    setState(() => zoomLevel = newZoom);
    _zoomWeb();
  }

  void _handleZoomChanged(double value) {
    debugPrint(
      " Zoom slider moved from ${zoomLevel.toStringAsFixed(2)}x to ${value.toStringAsFixed(2)}x",
    );
    setState(() => zoomLevel = value);
    _zoomWeb();
  }

  // Event handlers

  // WebView event handlers
  Future<void> _onWebViewCreated(InAppWebViewController controller) async {
    webViewController = controller;
    await BrowserDownloadIntegration.setupDownloadHandling(controller);
  }

  Future<void> _onLoadStop(
    InAppWebViewController controller,
    WebUri? url,
  ) async {
    final title = await controller.getTitle();
    final urlString = url.toString();

    setState(() {
      _textController.text = urlString;
      progress = 100;
      currentTitle = title ?? '';
      currentUrl = urlString;
    });

    await StateHelper.saveTabState(tabId: currentTabId, url: urlString);

    if (title != null && title.isNotEmpty) {
      final historyCubit = context.read<HistoryCubit>();
      final currentState = historyCubit.state;

      currentState.maybeWhen(
        loaded: (items, enabled) {
          if (enabled) {
            historyCubit.add(
              HistoryEntity(
                title: title,
                url: urlString,
                timestamp: DateTime.now(),
              ),
            );
          }
        },
        orElse: () {},
      );
    }
    await _saveCurrentTabSnapshot(controller, urlString, title);
    _zoomWeb();
  }

  void _handleSuggestionTap(String suggestion) {
    _textController.text = suggestion;
    setState(() {
      isSearchFocused = false;
      isTyping = false;
      searchSuggestions = [];
    });
    _goToUrl();
  }

  // Calculate suggestions position based on search bar position
  void _calculateSuggestionsPosition() {
    final position = UIHelper.calculateSuggestionsPosition(_searchBarKey);
    if (position > 0) {
      setState(() {
        _suggestionsTop = position;
      });
    } else {
      // Fallback position
      setState(() {
        _suggestionsTop = 64.0;
      });
    }
  }

  // Download and image handling methods
  void _showImageDownloadDialog(String imageSrc) {
    final imageDownloadService =
        DownloadDependencyInjection.imageDownloadService;
    imageDownloadService.showImageDownloadDialog(imageSrc, context: context);
  }

  Future<void> _saveCurrentTabSnapshot(
    InAppWebViewController controller,
    String urlString,
    String? title,
  ) async {
    // Ensure we always have a valid tab id to persist
    final currentId = tabId ?? 1;

    try {
      final screenshot = await controller.takeScreenshot();

      await _tabCubit.addOrUpdateTab(
        currentId,
        thumbnail: screenshot ?? Uint8List(0),
        url: urlString,
        title: title ?? '',
      );
    } catch (e) {
      debugPrint('⚠️ Unable to save current tab: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); //  Initialize responsive

    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final iconColor = themeProvider.getIconColor(isDarkMode);
    final toolbarColor = themeProvider.getZoomControlColor(isDarkMode);

    // Check for language changes
    final languageProvider = Provider.of<LanguageProvider>(context);
    final currentLanguage = languageProvider.currentLocale.languageCode;
    final currentLanguageName = languageProvider.currentLanguageName;

    // debugPrint("🔍 Build - Checking language: Current=$_currentLanguageCode, Provider=$currentLanguage ($currentLanguageName)");

    if (_currentLanguageCode != null &&
        _currentLanguageCode != currentLanguage) {
      // Language has changed, reload the page
      // debugPrint("🎯 BUILD DETECTED LANGUAGE CHANGE! Scheduling reload...");
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _onLanguageChanged(currentLanguage);
      });
    }

    return PopScope(
      canPop: false, // Không cho pop tự động
      onPopInvoked: (didPop) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) {
          Navigator.of(context).maybePop(); // hoặc chỉ return true;
        }
      },

      child: Scaffold(
        backgroundColor: BrowserColors.getScaffoldBackground(isDarkMode),
        body: SafeArea(
          child: OrientationBuilder(
            builder: (context, orientation) {
              final isLandscape = orientation == Orientation.landscape;
              return Stack(
            children: [
              if (isLandscape) ...[
                // ===== LANDSCAPE LAYOUT =====
                Row(
                  children: [
                    // LEFT: ZoomControls (vertical)
                    if (!isFullScreen && _showZoomBar)
                      Container(
                        width: SizeConfig.widthPercent(6),
                        decoration: BoxDecoration(
                          color: toolbarColor,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(SizeConfig.borderRadius * 2),
                            bottomRight: Radius.circular(SizeConfig.borderRadius * 2),
                          ),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: SizeConfig.widthPercent(1),
                        ),
                        child: ZoomControls(
                          zoomLevel: zoomLevel,
                          onZoomChanged: _handleZoomChanged,
                          onZoomOut: _handleZoomOut,
                          onZoomIn: _handleZoomIn,
                          axis: Axis.vertical,
                        ),
                      ),
                    // CENTER: SearchBar + WebView
                    Expanded(
                      child: Column(
                        children: [
                          // SearchBar at top
                          if (!isFullScreen && _showAddressBar)
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(
                                horizontal: SizeConfig.widthPercent(2),
                                vertical: SizeConfig.widthPercent(0),
                              ),
                              child: Container(
                                key: _searchBarKey,
                                child: BrowserSearchBar(
                                  controller: _textController,
                                  isSearchFocused: isSearchFocused,
                                  compact: true,
                                  onTap: () {
                                    setState(() {
                                      isSearchFocused = true;
                                      isTyping = true;
                                    });
                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                      _calculateSuggestionsPosition();
                                    });
                                  },
                                  onChanged: (value) async {
                                    setState(() { isTyping = true; });
                                    if (_suggestionsTop == 0) {
                                      WidgetsBinding.instance.addPostFrameCallback((_) {
                                        _calculateSuggestionsPosition();
                                      });
                                    }
                                    if (value.isNotEmpty) {
                                      final suggestions = await SearchHelper.fetchGoogleSuggestions(value);
                                      if (mounted) setState(() { searchSuggestions = suggestions; });
                                    } else {
                                      if (mounted) setState(() { searchSuggestions = []; });
                                    }
                                  },
                                  onSubmitted: _goToUrl,
                                  onClear: () {
                                    setState(() {
                                      _textController.clear();
                                      isTyping = false;
                                      searchSuggestions = [];
                                      isSearchFocused = true;
                                    });
                                  },
                                  onCancel: () {
                                    setState(() {
                                      isSearchFocused = false;
                                      isTyping = false;
                                      searchSuggestions = [];
                                    });
                                    UIHelper.unfocusKeyboard(context);
                                  },
                                ),
                              ),
                            ),
                          // WebView
                          Expanded(
                            child: Stack(
                              children: [
                                if (_isStateRestored)
                                  BrowserWebView(
                                    savedUrlToLoad: _savedUrlToLoad,
                                    initialUrl: widget.url,
                                    deviceType: currentDeviceType,
                                    onWebViewCreated: _onWebViewCreated,
                                    onLoadStop: _onLoadStop,
                                    onProgressChanged: (controller, p) {
                                      setState(() => progress = p);
                                    },
                                    onCreateWindow: (controller, createWindowRequest) =>
                                        WebViewEventsHelper.handleCreateWindow(
                                          controller: controller,
                                          createWindowRequest: createWindowRequest,
                                          context: context,
                                        ),
                                    onDownloadStart: (controller, request) =>
                                        WebViewEventsHelper.handleDownloadStart(
                                          request: request,
                                          context: context,
                                        ),
                                    onCreateContextMenu: (hitTestResult) =>
                                        WebViewEventsHelper.handleCreateContextMenu(
                                          hitTestResult: hitTestResult,
                                          onImageDownload: _showImageDownloadDialog,
                                        ),
                                  ),
                                if (!_isStateRestored)
                                  Container(
                                    color: BrowserColors.getScaffoldBackground(isDarkMode),
                                    child: const Center(child: CircularProgressIndicator()),
                                  ),
                                if (progress < 100)
                                  LinearProgressIndicator(
                                    value: progress / 100,
                                    backgroundColor: BrowserColors.getBorderColor(isDarkMode),
                                    valueColor: AlwaysStoppedAnimation<Color>(iconColor),
                                  ),
                                FullscreenButton(
                                  isFullScreen: isFullScreen,
                                  onPressed: () => ToolbarActionsHelper.handleFullscreenToggle(
                                    isFullScreen: isFullScreen,
                                    onFullscreenChanged: (value) => setState(() => isFullScreen = value),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // RIGHT: Toolbar (vertical)
                    if (!isFullScreen)
                      Container(
                        width: SizeConfig.widthPercent(7),
                        decoration: BoxDecoration(
                          color: toolbarColor,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(SizeConfig.borderRadius * 2),
                            bottomLeft: Radius.circular(SizeConfig.borderRadius * 2),
                          ),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: SizeConfig.widthPercent(1),
                        ),
                        child: BrowserToolbar(
                          webViewController: webViewController,
                          currentDeviceType: currentDeviceType,
                          axis: Axis.vertical,
                          onHome: () => ToolbarActionsHelper.handleHome(
                            context: context,
                            webViewController: webViewController,
                            onUrlChanged: (url) => setState(() => _textController.text = url),
                          ),
                          onBookmarks: () => ToolbarActionsHelper.handleBookmarks(
                            context: context,
                            webViewController: webViewController,
                          ),
                          onReload: () => ToolbarActionsHelper.handleReload(webViewController),
                          onBack: () => ToolbarActionsHelper.handleBack(webViewController),
                          onForward: () => ToolbarActionsHelper.handleForward(webViewController),
                          onMore: () => ToolbarActionsHelper.handleMore(
                            context: context,
                            webViewController: webViewController,
                            currentDeviceType: currentDeviceType,
                            onDeviceSwitch: _switchDeviceView,
                            onUrlSelected: navigateToUrl,
                            onFullscreenToggle: () => setState(() => isFullScreen = !isFullScreen),
                          ),
                          onSettings: () => ToolbarActionsHelper.handleSettings(context),
                          onTabs: () => ToolbarActionsHelper.handleTabs(
                            context: context,
                            webViewController: webViewController,
                            tabId: tabId,
                          ),
                          onDownloads: () => ToolbarActionsHelper.handleDownloads(context),
                          onHistory: () => ToolbarActionsHelper.handleHistory(context, webViewController),
                          onDesktopView: () => ToolbarActionsHelper.handleDesktopView(
                            currentDeviceType: currentDeviceType,
                            onDeviceSwitch: _switchDeviceView,
                          ),
                          onShare: () => ToolbarActionsHelper.handleShare(webViewController),
                        ),
                      ),
                  ],
                ),
                // Search suggestions overlay (landscape)
                if (isTyping && searchSuggestions.isNotEmpty)
                  SearchSuggestions(
                    suggestions: searchSuggestions,
                    topPosition: SizeConfig.buttonHeight + SizeConfig.widthPercent(2) * 2,
                    onSuggestionTap: _handleSuggestionTap,
                    searchQuery: _textController.text,
                  ),
              ] else ...[
                // ===== PORTRAIT LAYOUT (original) =====
              Column(
                children: [
                  if (!isFullScreen)
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: themeProvider.isSolidTheme ? toolbarColor : null,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.widthPercent(
                          2,
                        ), //  Responsive horizontal padding (2% of screen width)
                        vertical: SizeConfig.widthPercent(
                          2,
                        ), //  Responsive vertical padding
                      ),
                      child: Column(
                        children: [
                          // Search bar always first
                          if (_showAddressBar) ...[
                            Container(
                              key: _searchBarKey,
                              child: BrowserSearchBar(
                                controller: _textController,
                                isSearchFocused: isSearchFocused,
                                onTap: () {
                                  setState(() {
                                    isSearchFocused = true;
                                    isTyping = true;
                                  });
                                  // Calculate position for suggestions after the widget is built
                                  WidgetsBinding.instance.addPostFrameCallback((
                                    _,
                                  ) {
                                    _calculateSuggestionsPosition();
                                  });
                                },
                                onChanged: (value) async {
                                  setState(() {
                                    isTyping = true;
                                  });

                                  // Ensure suggestions position is calculated
                                  if (_suggestionsTop == 0) {
                                    WidgetsBinding.instance
                                        .addPostFrameCallback((_) {
                                          _calculateSuggestionsPosition();
                                        });
                                  }

                                  if (value.isNotEmpty) {
                                    final suggestions =
                                        await SearchHelper.fetchGoogleSuggestions(
                                          value,
                                        );
                                    if (mounted) {
                                      setState(() {
                                        searchSuggestions = suggestions;
                                      });
                                    }
                                  } else {
                                    if (mounted) {
                                      setState(() {
                                        searchSuggestions = [];
                                      });
                                    }
                                  }
                                },
                                onSubmitted: _goToUrl,
                                onClear: () {
                                  setState(() {
                                    _textController.clear();
                                    isTyping = false;
                                    searchSuggestions = [];
                                    isSearchFocused =
                                        true; // Keep focused when clearing
                                  });
                                },
                                onCancel: () {
                                  setState(() {
                                    isSearchFocused = false;
                                    isTyping = false;
                                    searchSuggestions = [];
                                  });
                                  UIHelper.unfocusKeyboard(context);
                                },
                              ),
                            ),
                          ],

                          // Swap position between Toolbar and ZoomBar based on setting
                          if (_swapBarPositions) ...[
                            // When swapped: ZoomBar on top (Toolbar will be at bottom)
                            if (_showZoomBar)
                              ZoomControls(
                                zoomLevel: zoomLevel,
                                onZoomChanged: _handleZoomChanged,
                                onZoomOut: _handleZoomOut,
                                onZoomIn: _handleZoomIn,
                              ),
                          ] else ...[
                            // Default: Toolbar on top (ZoomBar will be at bottom)
                            Container(
                              margin: EdgeInsets.only(
                                top: SizeConfig.widthPercent(2),
                              ),
                              decoration: BoxDecoration(
                                color: toolbarColor,
                                borderRadius: BorderRadius.circular(
                                  SizeConfig.borderRadius * 2,
                                ),
                              ),
                              child: BrowserToolbar(
                                webViewController: webViewController,
                                currentDeviceType: currentDeviceType,
                                onHome:
                                    () => ToolbarActionsHelper.handleHome(
                                      context: context,
                                      webViewController: webViewController,
                                      onUrlChanged:
                                          (url) => setState(
                                            () => _textController.text = url,
                                          ),
                                    ),
                                onBookmarks:
                                    () => ToolbarActionsHelper.handleBookmarks(
                                      context: context,
                                      webViewController: webViewController,
                                    ),
                                onReload:
                                    () => ToolbarActionsHelper.handleReload(
                                      webViewController,
                                    ),
                                onBack:
                                    () => ToolbarActionsHelper.handleBack(
                                      webViewController,
                                    ),
                                onForward:
                                    () => ToolbarActionsHelper.handleForward(
                                      webViewController,
                                    ),
                                onMore:
                                    () => ToolbarActionsHelper.handleMore(
                                      context: context,
                                      webViewController: webViewController,
                                      currentDeviceType: currentDeviceType,
                                      onDeviceSwitch: _switchDeviceView,
                                      onUrlSelected: navigateToUrl,
                                      onFullscreenToggle:
                                          () => setState(
                                            () => isFullScreen = !isFullScreen,
                                          ),
                                    ),
                                onSettings:
                                    () => ToolbarActionsHelper.handleSettings(
                                      context,
                                    ),
                                onTabs:
                                    () => ToolbarActionsHelper.handleTabs(
                                      context: context,
                                      webViewController: webViewController,
                                      tabId: tabId,
                                    ),
                                onDownloads:
                                    () => ToolbarActionsHelper.handleDownloads(
                                      context,
                                    ),
                                onHistory:
                                    () => ToolbarActionsHelper.handleHistory(
                                      context,
                                      webViewController,
                                    ),
                                onDesktopView:
                                    () =>
                                        ToolbarActionsHelper.handleDesktopView(
                                          currentDeviceType: currentDeviceType,
                                          onDeviceSwitch: _switchDeviceView,
                                        ),
                                onShare:
                                    () => ToolbarActionsHelper.handleShare(
                                      webViewController,
                                    ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                  // WebView with overlays
                  Expanded(
                    child: Stack(
                      children: [
                        if (_isStateRestored)
                          BrowserWebView(
                            savedUrlToLoad: _savedUrlToLoad,
                            initialUrl: widget.url,
                            deviceType: currentDeviceType,
                            onWebViewCreated: _onWebViewCreated,
                            onLoadStop: _onLoadStop,
                            onProgressChanged: (controller, p) {
                              setState(() => progress = p);
                            },
                            onCreateWindow:
                                (controller, createWindowRequest) =>
                                    WebViewEventsHelper.handleCreateWindow(
                                      controller: controller,
                                      createWindowRequest: createWindowRequest,
                                      context: context,
                                    ),
                            onDownloadStart:
                                (controller, request) =>
                                    WebViewEventsHelper.handleDownloadStart(
                                      request: request,
                                      context: context,
                                    ),
                            onCreateContextMenu:
                                (hitTestResult) =>
                                    WebViewEventsHelper.handleCreateContextMenu(
                                      hitTestResult: hitTestResult,
                                      onImageDownload: _showImageDownloadDialog,
                                    ),
                          ),

                        // Loading indicator while restoring state
                        if (!_isStateRestored)
                          Container(
                            color: BrowserColors.getScaffoldBackground(
                              isDarkMode,
                            ),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),

                        // Progress bar
                        if (progress < 100)
                          LinearProgressIndicator(
                            value: progress / 100,
                            backgroundColor: BrowserColors.getBorderColor(
                              isDarkMode,
                            ),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              iconColor,
                            ),
                          ),

                        // Fullscreen toggle
                        FullscreenButton(
                          isFullScreen: isFullScreen,
                          onPressed:
                              () => ToolbarActionsHelper.handleFullscreenToggle(
                                isFullScreen: isFullScreen,
                                onFullscreenChanged:
                                    (value) =>
                                        setState(() => isFullScreen = value),
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // Search suggestions overlay
              if (isTyping && searchSuggestions.isNotEmpty)
                SearchSuggestions(
                  suggestions: searchSuggestions,
                  topPosition:
                      SizeConfig.buttonHeight +
                      SizeConfig.widthPercent(2) *
                          2, //  Responsive top position (button height + padding)
                  onSuggestionTap: _handleSuggestionTap,
                  searchQuery: _textController.text,
                ),

              // ZoomBar or Toolbar at bottom based on swap setting
              if (!isFullScreen)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child:
                      _swapBarPositions
                          ? // When swapped: Toolbar at bottom with background
                          Container(
                            decoration: BoxDecoration(
                              color: toolbarColor,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, -2),
                                ),
                              ],
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: SizeConfig.widthPercent(2),
                              vertical: SizeConfig.widthPercent(2),
                            ),
                            child: BrowserToolbar(
                              webViewController: webViewController,
                              onHome:
                                  () => ToolbarActionsHelper.handleHome(
                                    context: context,
                                    webViewController: webViewController,
                                    onUrlChanged:
                                        (url) => setState(
                                          () => _textController.text = url,
                                        ),
                                  ),
                              onBookmarks:
                                  () => ToolbarActionsHelper.handleBookmarks(
                                    context: context,
                                    webViewController: webViewController,
                                  ),
                              onReload:
                                  () => ToolbarActionsHelper.handleReload(
                                    webViewController,
                                  ),
                              onBack:
                                  () => ToolbarActionsHelper.handleBack(
                                    webViewController,
                                  ),
                              onForward:
                                  () => ToolbarActionsHelper.handleForward(
                                    webViewController,
                                  ),
                              onMore:
                                  () => ToolbarActionsHelper.handleMore(
                                    context: context,
                                    webViewController: webViewController,
                                    currentDeviceType: currentDeviceType,
                                    onDeviceSwitch: _switchDeviceView,
                                    onUrlSelected: navigateToUrl,
                                    onFullscreenToggle:
                                        () => setState(
                                          () => isFullScreen = !isFullScreen,
                                        ),
                                  ),
                              onSettings:
                                  () => ToolbarActionsHelper.handleSettings(
                                    context,
                                  ),
                              onTabs:
                                  () => ToolbarActionsHelper.handleTabs(
                                    context: context,
                                    webViewController: webViewController,
                                    tabId: tabId,
                                  ),
                              onDownloads:
                                  () => ToolbarActionsHelper.handleDownloads(
                                    context,
                                  ),
                              onHistory:
                                  () => ToolbarActionsHelper.handleHistory(
                                    context,
                                    webViewController,
                                  ),
                              onDesktopView:
                                  () => ToolbarActionsHelper.handleDesktopView(
                                    currentDeviceType: currentDeviceType,
                                    onDeviceSwitch: _switchDeviceView,
                                  ),
                              onShare:
                                  () => ToolbarActionsHelper.handleShare(
                                    webViewController,
                                  ),
                            ),
                          )
                          : // Default: ZoomBar at bottom (if enabled)
                          _showZoomBar
                          ? ZoomControls(
                            zoomLevel: zoomLevel,
                            onZoomChanged: _handleZoomChanged,
                            onZoomOut: _handleZoomOut,
                            onZoomIn: _handleZoomIn,
                          )
                          : const SizedBox.shrink(),
                ),
            ], // end portrait
          ],
            
          );
          },
          ),
        ),
      ),
    );
  }

  Future<bool> _onWillPop() async {
    // 1️ Nếu đang mở suggestions → Đóng suggestions
    if (isSearchFocused || (isTyping && searchSuggestions.isNotEmpty)) {
      setState(() {
        isTyping = false;
        searchSuggestions = [];
        isSearchFocused = false;
      });
      UIHelper.unfocusKeyboard(context);
      return false; // Không thoát
    }

    // 2️ Nếu WebView có thể back → Back trong WebView
    if (webViewController != null) {
      final canGoBack = await webViewController!.canGoBack();
      if (canGoBack) {
        await webViewController!.goBack();
        return false; // Không thoát
      }
    }

    // 3️ Nếu không thể back → Hiển thị "Nhấn lại để thoát"
    final now = DateTime.now();
    if (_lastBackPressed == null ||
        now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
      _lastBackPressed = now;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nhấn Back lần nữa để thoát'),
          duration: Duration(seconds: 2),
        ),
      );
      return false; // Không thoát
    }
    await LifecycleHelper.handleTabSavingOnExit(_tabCubit);
    // 4️ Nhấn lần 2 trong 2 giây → Ẩn app về màn hình chính
    await SystemChannels.platform.invokeMethod('SystemNavigator.pop');
    return true; //  Cho phép pop
  }
}

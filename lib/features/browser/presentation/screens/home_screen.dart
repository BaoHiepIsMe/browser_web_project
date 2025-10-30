import 'dart:async';
import 'dart:convert';
import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/browsersearchbar.dart';
import 'package:browser_web_project/features/container_tab/presentation/cubits/tab_cubit.dart';
import 'package:browser_web_project/features/homepage/presentation/cubits/homepage_cubit.dart';
import 'package:browser_web_project/features/settings/presentation/screens/action_setting.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/presentation/cubits/search_engine_cubit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_bloc/flutter_bloc.dart';
// Widgets
import 'package:browser_web_project/features/browser/presentation/widgets/browsertoolbar.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/searchsuggestion.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/zoomcontrol.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/browserwebview.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/fullscreen_button.dart';

// Other imports
import 'package:browser_web_project/features/browser/presentation/widgets/acction_select.dart';

import 'package:browser_web_project/features/history/presentation/cubits/history_cubit.dart';
import 'package:browser_web_project/features/history/domain/entities/history_entity.dart';
import 'package:browser_web_project/features/download/di/download_dependency_injection.dart';
import 'package:browser_web_project/features/download/integration/browser_download_integration.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/device_selector.dart';
import 'package:browser_web_project/features/browser/services/app_state_service.dart';
import 'package:browser_web_project/features/browser/services/toolbar_settings_service.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/services/desktop_website_service.dart';
import 'package:browser_web_project/core/providers/language_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class HomeScreen extends StatefulWidget {
  final String url;

  const HomeScreen({super.key, required this.url});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver{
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
  String get currentTabId => context.read<TabCubit>().currentTabId?.toString() ?? 'default';
  int? get tabId => context.read<TabCubit>().currentTabId;

  late TabCubit _tabCubit;


  @override
  void initState() {
    super.initState();
     WidgetsBinding.instance.addObserver(this);
     _tabCubit = context.read<TabCubit>(); 

    // debugPrint("🔄 Restored tab $currentTabId state → url: ${_textController.text}");
    _restoreSavedState();
    _loadPortraitSettings();
    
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
    _settingsSubscription = ToolbarSettingsService.instance.settingsStream.listen(
      (settings) {
        if (mounted) {
          setState(() {
            _showAddressBar = settings['showAddressBar'] ?? true;
            _showZoomBar = settings['showZoomBar'] ?? true;
            _swapBarPositions = settings['swapBarPositions'] ?? false;
          });
        }
      },
    );

  }

 @override
void dispose() {
  _homepageSub?.cancel();
  _settingsSubscription?.cancel();
  _textController.dispose();
  _tabCubit.clearCurrentTab();
  
  // ✅ Fire-and-forget async call
  _handleTabSavingOnExit().catchError((error) {
    debugPrint('Error during tab saving on exit: $error');
  });

  DesktopWebsiteService.removeListener(_onDesktopWebsitePreferenceChanged);
  WidgetsBinding.instance.removeObserver(this);
  super.dispose();
}
 @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.detached) {
      debugPrint("📦 App is going to background — saving tabs...");
      await _handleTabSavingOnExit(); //  Lưu ngay khi app bị ẩn
    }
  }
Future<void> _handleTabSavingOnExit() async {
  try {
    final isPinned = await _tabCubit.loadPinnedMode();
    
    //  XÓA dòng này:
    // tabCubit.initTabs(2);
    
    debugPrint("🔍 isPinned value: $isPinned");

    if (!isPinned) {
      //  Xóa tất cả tabs đã lưu
      await _tabCubit.closeAllTabs();
      debugPrint("🗑️ Cleared all tabs on app exit because pinned = false");
    } else {
      debugPrint("💾 Keeping tabs for next launch because pinned = true");
    }
  } catch (e) {
    debugPrint('❌ Error in _handleTabSavingOnExit: $e');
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
    
    debugPrint("🔄 Desktop website preference changed: $enabled → currentDeviceType: ${currentDeviceType.name} → WebView reloaded");
  }

  /// Handle language changes and reload page
  Future<void> _onLanguageChanged(String newLanguageCode) async {
    if (_currentLanguageCode != newLanguageCode && webViewController != null) {
      debugPrint("🌐🌐🌐 LANGUAGE CHANGE DETECTED 🌐🌐🌐");
      debugPrint("🌐 Old Language: $_currentLanguageCode");
      debugPrint("🌐 New Language: $newLanguageCode");
      _currentLanguageCode = newLanguageCode;
      
      // Get Accept-Language header based on new language
      String acceptLanguage;
      switch (newLanguageCode) {
        case 'vi':
          acceptLanguage = 'vi-VN,vi;q=0.9,en-US;q=0.8,en;q=0.7';
          break;
        case 'en':
        default:
          acceptLanguage = 'en-US,en;q=0.9,vi-VN;q=0.8,vi;q=0.7';
      }
      
      // Update navigator language with JavaScript
      await webViewController!.evaluateJavascript(source: """
        (function() {
          Object.defineProperty(navigator, 'language', {
            get: function() { return '$newLanguageCode'; }
          });
          Object.defineProperty(navigator, 'languages', {
            get: function() { return ['$newLanguageCode']; }
          });
        })();
      """);
      
      // Get current URL
      final currentUrl = await webViewController!.getUrl();
      debugPrint("🌐 Current URL: $currentUrl");
      
      // Reload the page with new language headers
      if (currentUrl != null) {
        debugPrint("🌐 Accept-Language: $acceptLanguage");
        debugPrint("🔄 Starting page reload...");
        
        await webViewController!.loadUrl(
          urlRequest: URLRequest(
            url: currentUrl,
            headers: {'Accept-Language': acceptLanguage},
          ),
        );
        
        debugPrint("✅ Page reloaded successfully with language: $newLanguageCode");
        debugPrint("🌐🌐🌐 LANGUAGE CHANGE COMPLETE 🌐🌐🌐");
        
        // Show a snackbar to confirm language change
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '🌐 Page reloaded in ${newLanguageCode.toUpperCase()}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              duration: const Duration(seconds: 2),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        debugPrint("❌ Cannot reload: URL is null");
      }
    } else {
      if (_currentLanguageCode == newLanguageCode) {
        debugPrint("🌐 Language unchanged: $newLanguageCode");
      }
      if (webViewController == null) {
        debugPrint("❌ Cannot change language: WebViewController is null");
      }
    }
  }

  // Portrait mode settings management
  Future<void> _loadPortraitSettings() async {
    try {
      final settings = await ToolbarSettingsService.instance.getAllSettings();
      if (mounted) {
        setState(() {
          _showAddressBar = settings['showAddressBar'] ?? true;
          _showZoomBar = settings['showZoomBar'] ?? true;
          _swapBarPositions = settings['swapBarPositions'] ?? false;
        });
      }
    } catch (e) {
      debugPrint('Failed to load portrait settings: $e');
    }
  }

 Future<void> _restoreSavedState() async {
  try {
    final tabCubit = context.read<TabCubit>();
    final isPinned = await tabCubit.loadPinnedMode();

    if (isPinned) {
      //  Chỉ restore nếu pinned = true
      final int? savedTabId = await tabCubit.loadSavedTabId();

      if (savedTabId != null) {
        final String? savedUrl = await tabCubit.loadUrl(savedTabId);

        if (savedUrl != null && savedUrl.isNotEmpty) {
          setState(() {
            _textController.text = savedUrl;
            _savedUrlToLoad = savedUrl;
            _isStateRestored = true;
          });

          if (webViewController != null) {
            webViewController!.loadUrl(
              urlRequest: URLRequest(url: WebUri(savedUrl)),
            );
          }

          debugPrint(" Restored tab #$savedTabId → URL = $savedUrl");
          return;
        }
      }
    }
    //  KHÔNG XÓA ở đây nữa - để user dùng bình thường

    // Load URL mặc định
    setState(() {
      _isStateRestored = true;
      _textController.text = widget.url;
      _savedUrlToLoad = widget.url;
    });
  } catch (e) {
    debugPrint("⚠ Error restoring tabs: $e");
    setState(() {
      _isStateRestored = true;
      _textController.text = widget.url;
    });
  }
}

  // Device management
  void _switchDeviceView(DeviceType deviceType) {
    setState(() {
      currentDeviceType = deviceType;
    });

    AppStateService.saveTabState(currentTabId, deviceType: deviceType);
    
    // Update desktop website preference to match device type
    DesktopWebsiteService.setRequestDesktopWebsite(deviceType == DeviceType.desktop);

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
    
    debugPrint("🔄 Tab $currentTabId device switched to: ${deviceType.name} → desktop preference updated → WebView reloaded");
  }

  void _applyMobileSettings() {
    webViewController?.setSettings(settings: InAppWebViewSettings(
      userAgent: "Mozilla/5.0 (iPhone; CPU iPhone OS 14_7_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/14.1.2 Mobile/15E148 Safari/604.1",
    ));
    
    webViewController?.evaluateJavascript(
      source: """
        var viewport = document.querySelector('meta[name=viewport]');
        if (viewport) {
          viewport.setAttribute('content', 'width=device-width, initial-scale=1.0, user-scalable=yes');
        } else {
          var meta = document.createElement('meta');
          meta.name = 'viewport';
          meta.content = 'width=400, initial-scale=${zoomLevel}, user-scalable=yes';
          document.getElementsByTagName('head')[0].appendChild(meta);
        }
        
        document.body.style.maxWidth = '';
        document.body.style.margin = '';
        document.body.style.width = '';
        document.body.style.zoom = '1.0';
      """,
    );
    debugPrint("📱 Applied Mobile settings with zoom: ${zoomLevel}x");
  }

  void _applyDesktopSettings() {
    webViewController?.setSettings(settings: InAppWebViewSettings(
      userAgent: "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36",
    ));
    
    webViewController?.evaluateJavascript(
      source: """
        var viewport = document.querySelector('meta[name=viewport]');
        if (viewport) {
          viewport.setAttribute('content', 'width=1024, initial-scale=${zoomLevel}, user-scalable=yes');
        } else {
          var meta = document.createElement('meta');
          meta.name = 'viewport';
          meta.content = 'width=device-width, initial-scale=${zoomLevel}, user-scalable=yes';
          document.getElementsByTagName('head')[0].appendChild(meta);
        }
        
        document.body.style.maxWidth = 'none';
        document.body.style.margin = 'unset';
        document.body.style.width = 'auto';
      """,
    );
    debugPrint(" Applied Desktop settings with zoom: ${zoomLevel}x");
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
      
      debugPrint(" Applied settings for currentDeviceType: ${currentDeviceType.name} → WebView reloaded");
    }
  }

  // Search and navigation


Future<List<String>> fetchGoogleSuggestions(String query) async {
  try {
    final url = Uri.parse(
      'https://suggestqueries.google.com/complete/search?client=firefox&q=$query',
    );

    //  Thêm header giả lập trình duyệt
    final response = await http.get(
      url,
      headers: {
        'User-Agent':
            'Mozilla/5.0 (Windows NT 10.0; Win64; x64) '
            'AppleWebKit/537.36 (KHTML, like Gecko) '
            'Chrome/106.0.0.0 Safari/537.36',
        'Accept': 'application/json,text/plain,*/*',
      },
    ).timeout(const Duration(seconds: 5)); // ⏱️ Timeout phòng treo

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return List<String>.from(data[1]); // dữ liệu gợi ý
    } else {
      print(' Google suggest API lỗi: ${response.statusCode}');
    }
  } on http.ClientException catch (e) {
    print(' ClientException: $e');
  } on FormatException catch (e) {
    print(' JSON decode error: $e');
  } catch (e) {
    print(' Lỗi khác: $e');
  }
  return [];
}

  void _goToUrl() {
    String input = _textController.text.trim();
    _navigateToUrl(input);
  }

 void _navigateToUrl(String input) {
  String finalUrl;

  // Nếu là URL trực tiếp thì load luôn
  if (input.startsWith('http://') || input.startsWith('https://')) {
    finalUrl = input;
  } else if (RegExp(r'^[a-zA-Z0-9\-\.]+\.[a-z]{2,}$').hasMatch(input)) {
    finalUrl = 'https://$input';
  } else {
    // Lấy engine hiện tại từ SearchEngineCubit
    final searchEngineCubit = context.read<SearchEngineCubit>();
    final currentEngine = searchEngineCubit.state.currentEngine;

    // Nếu chưa có engine thì dùng Google mặc định
    final engineUrl = (currentEngine?.url.isNotEmpty ?? false)
        ? currentEngine!.url
        : "https://www.google.com/search?q=%s";

    // Thay %s bằng query người dùng
    finalUrl = engineUrl.replaceAll("%s", Uri.encodeComponent(input));
  }

  _textController.text = input;
  webViewController?.loadUrl(urlRequest: URLRequest(url: WebUri(finalUrl)));
  AppStateService.saveTabState(currentTabId, url: finalUrl);

  setState(() {
    isTyping = false;
    searchSuggestions = [];
    isSearchFocused = false;
  });
  FocusScope.of(context).unfocus();

  debugPrint("🔗 Navigating to: $finalUrl");
}


  void navigateToUrl(String url) {
    _navigateToUrl(url);
  }

  // Zoom controls
  void _zoomWeb() {
    final zoom = zoomLevel.toStringAsFixed(2);
    debugPrint(" Tab $currentTabId zoom level changed: ${zoom}x (${(zoomLevel * 100).toInt()}%)");
    webViewController?.evaluateJavascript(
      source: "document.body.style.zoom = '$zoom'",
    );
    AppStateService.saveTabState(currentTabId, zoomLevel: zoomLevel);
  }

  void _handleZoomOut() {
    final newZoom = (zoomLevel - 0.05).clamp(0.5, 1.0);
    debugPrint(" Zoom out: ${zoomLevel.toStringAsFixed(2)}x → ${newZoom.toStringAsFixed(2)}x");
    setState(() => zoomLevel = newZoom);
    _zoomWeb();
  }

  void _handleZoomIn() {
    final newZoom = (zoomLevel + 0.05).clamp(0.5, 1.0);
    debugPrint(" Zoom in: ${zoomLevel.toStringAsFixed(2)}x → ${newZoom.toStringAsFixed(2)}x");
    setState(() => zoomLevel = newZoom);
    _zoomWeb();
  }

  void _handleZoomChanged(double value) {
    debugPrint(" Zoom slider moved from ${zoomLevel.toStringAsFixed(2)}x to ${value.toStringAsFixed(2)}x");
    setState(() => zoomLevel = value);
    _zoomWeb();
  }

  // Event handlers

  // WebView event handlers
  Future<void> _onWebViewCreated(InAppWebViewController controller) async {
    webViewController = controller;
    await BrowserDownloadIntegration.setupDownloadHandling(controller);
  }

  Future<void> _onLoadStop(InAppWebViewController controller, WebUri? url) async {
    final title = await controller.getTitle();
    final urlString = url.toString();

    setState(() {
      _textController.text = urlString;
      progress = 100;
      currentTitle = title ?? '';
      currentUrl = urlString;
    });

    await AppStateService.saveTabState(currentTabId, url: urlString);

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

    _zoomWeb();

    // Apply settings based on currentDeviceType (which reflects desktop website preference)
    switch (currentDeviceType) {
      case DeviceType.mobile:
        _applyMobileSettings();
        break;
      case DeviceType.desktop:
        _applyDesktopSettings();
        break;
    }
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
    final RenderBox? renderBox = _searchBarKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox != null) {
      final position = renderBox.localToGlobal(Offset.zero);
      final size = renderBox.size;
      setState(() {
        _suggestionsTop = position.dy + size.height; // 8px padding below search bar
      });
    } else {
      // Fallback position - typically search bar is around 64px from top (8px padding + 48px height + 8px padding)
      setState(() {
        _suggestionsTop = 64.0;
      });
    }
  }

  // Download and image handling methods
  void _showImageDownloadDialog(String imageSrc) {
    final imageDownloadService = DownloadDependencyInjection.imageDownloadService;
    imageDownloadService.showImageDownloadDialog(imageSrc, context: context);
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); //  Initialize responsive
    
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final iconColor = themeProvider.getIconColor(isDarkMode);
    

    // Check for language changes
    final languageProvider = Provider.of<LanguageProvider>(context);
    final currentLanguage = languageProvider.currentLocale.languageCode;
    final currentLanguageName = languageProvider.currentLanguageName;
    
    debugPrint("🔍 Build - Checking language: Current=$_currentLanguageCode, Provider=$currentLanguage ($currentLanguageName)");
    
    if (_currentLanguageCode != null && _currentLanguageCode != currentLanguage) {
      // Language has changed, reload the page
      debugPrint("🎯 BUILD DETECTED LANGUAGE CHANGE! Scheduling reload...");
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
        child: Stack(
          children: [
            Column(
              children: [
            if (!isFullScreen)
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.widthPercent(2), //  Responsive horizontal padding (2% of screen width)
                  vertical: SizeConfig.widthPercent(2), //  Responsive vertical padding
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
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              _calculateSuggestionsPosition();
                            });
                          },
                        onChanged: (value) async {
                          setState(() {
                            isTyping = true;
                          });
                          
                          // Ensure suggestions position is calculated
                          if (_suggestionsTop == 0) {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              _calculateSuggestionsPosition();
                            });
                          }
                          
                          if (value.isNotEmpty) {
                            final suggestions = await fetchGoogleSuggestions(value);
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
                            isSearchFocused = true; // Keep focused when clearing
                          });
                        },
                        onCancel: () {
                          setState(() {
                            isSearchFocused = false;
                            isTyping = false;
                            searchSuggestions = [];
                          });
                          FocusScope.of(context).unfocus();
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
                      BrowserToolbar(
                        webViewController: webViewController,
                        onHome: () async {
                          final homepageCubit = context.read<HomepageCubit>();
                          await homepageCubit.loadHomepage();
                          final state = homepageCubit.state;
                          state.maybeWhen(
                            loaded: (url) {
                              webViewController?.loadUrl(urlRequest: URLRequest(url: WebUri(url)));
                              setState(() {
                                _textController.text = url;
                              });
                            },
                            orElse: () {},
                          );
                        },
                        onBookmarks: () async {
                          final title = await webViewController?.getTitle();
                          final url = (await webViewController?.getUrl())?.toString();
                          if (title != null && url != null) {
                            Navigator.pushNamed(
                              context,
                              '/bookmarks',
                              arguments: {'title': title, 'url': url},
                            );
                          }
                        },
                        onReload: () => webViewController?.reload(),
                        onBack: () async {
                          if (await webViewController?.canGoBack() ?? false) {
                            webViewController?.goBack();
                          }
                        },
                        onForward: () async {
                          if (await webViewController?.canGoForward() ?? false) {
                            webViewController?.goForward();
                          }
                        },
                        onMore: () async {
                          final title = await webViewController?.getTitle();
                          final url = (await webViewController?.getUrl())?.toString();
                          showOptions(
                            context, 
                            title, 
                            url,
                            currentDeviceType,
                            _switchDeviceView,
                            webViewController,
                            onUrlSelected: (selectedUrl) {
                              navigateToUrl(selectedUrl);
                            },
                            onFullscreenToggle: () async {
                              setState(() => isFullScreen = !isFullScreen);
                              await AppStateService.saveFullScreenState(isFullScreen);
                            },
                          );
                        },
                        onSettings: () => showOptionSetting(context),
                        onTabs: () async {
                          final title = await webViewController?.getTitle();
                          final url = (await webViewController?.getUrl())?.toString();
                          final screenshot = await webViewController?.takeScreenshot() as Uint8List;
                          if (!mounted) return;
                          final int id = tabId ?? 1;

                          context.read<TabCubit>().addOrUpdateTab(
                            id,
                            thumbnail: screenshot,
                            url: url ?? "",
                            title: title ?? "",
                          );

                          Navigator.pushNamed(context, '/tab');
                        },
                        onDownloads: () {
                          Navigator.pushNamed(context, '/downloads');
                        },
                        onHistory: () {
                          Navigator.pushNamed(context, '/history');
                        },
                        onDesktopView: () {
                          _switchDeviceView(currentDeviceType == DeviceType.mobile ? DeviceType.desktop : DeviceType.mobile);
                        },
                        onShare: () async {
                          final url = (await webViewController?.getUrl())?.toString();
                          final title = await webViewController?.getTitle();
                          if (url != null) {
                            await Share.share(
                              url,
                              subject: title ?? 'Shared from Browser',
                            );
                          }
                        },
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
                    onCreateWindow: (controller, createWindowRequest) async {
                      try {
                        final uri = createWindowRequest.request.url;
                        if (uri != null) {
                          final url = uri.toString();
                          if (DownloadDependencyInjection.webViewInterceptor.shouldInterceptNavigation(url)) {
                            String? fileName;
                            try {
                              fileName = await DownloadDependencyInjection.webViewInterceptor.getFilenameFromContentDisposition(url);
                            } catch (_) {}
                            fileName ??= DownloadDependencyInjection.webViewInterceptor.getSuggestedFileName(url);
                            fileName ??= "download_${DateTime.now().millisecondsSinceEpoch}";
                            await BrowserDownloadIntegration.handleDownloadWithContext(
                              context,
                              url,
                              fileName,
                            );
                          } else {
                            await controller.loadUrl(urlRequest: URLRequest(url: WebUri(url)));
                          }
                        }
                        return true;
                      } catch (e) {
                        debugPrint('onCreateWindow error: $e');
                        return false;
                      }
                    },
                    onDownloadStart: (controller, request) async {
                      try {
                        final url = request.url.toString();
                        String? fileName = request.suggestedFilename;
                        fileName ??= await DownloadDependencyInjection.webViewInterceptor.getFilenameFromContentDisposition(url);
                        fileName ??= DownloadDependencyInjection.webViewInterceptor.getSuggestedFileName(url);
                        fileName ??= "download_${DateTime.now().millisecondsSinceEpoch}";
                        await BrowserDownloadIntegration.handleDownloadWithContext(
                          context,
                          url,
                          fileName,
                        );
                      } catch (e) {
                        debugPrint('onDownloadStartRequest error: $e');
                      }
                    },
                    onCreateContextMenu: (hitTestResult) async {
                      if (hitTestResult.type == InAppWebViewHitTestResultType.IMAGE_TYPE ||
                          hitTestResult.type == InAppWebViewHitTestResultType.SRC_IMAGE_ANCHOR_TYPE) {
                        final src = hitTestResult.extra ?? "";
                        _showImageDownloadDialog(src);
                      }
                    },
                  ),

                  // Loading indicator while restoring state
                  if (!_isStateRestored)
                    Container(
                      color: BrowserColors.getScaffoldBackground(isDarkMode),
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ),
                    ),

                  // Progress bar
                  if (progress < 100) 
                    LinearProgressIndicator(
                      value: progress / 100,
                      backgroundColor: BrowserColors.getBorderColor(isDarkMode),
                      valueColor: AlwaysStoppedAnimation<Color>(iconColor),
                    ),

                  // Fullscreen toggle
                  FullscreenButton(
                    isFullScreen: isFullScreen,
                    onPressed: () async {
                      setState(() => isFullScreen = !isFullScreen);
                      await AppStateService.saveFullScreenState(isFullScreen);
                    },
                  ),
                ],
              ),
            ),
              ],
            ),
            
            // Overlay and Search Suggestions - Positioned on top of everything including toolbar
            // if ((isTyping && searchSuggestions.isNotEmpty) || isSearchFocused)
            //   Positioned.fill(
            //     child: GestureDetector(
            //       onTap: () {
            //         setState(() {
            //           isTyping = false;
            //           searchSuggestions = [];
            //           isSearchFocused = false;
            //         });
            //         FocusScope.of(context).unfocus();
            //       },
            //       behavior: HitTestBehavior.translucent,
            //       child: Container(
            //         color: BrowserColors.getOverlayColor(isDarkMode),
            //       ),
            //     ),
            //   ),
            
            // Search suggestions overlay
            if (isTyping && searchSuggestions.isNotEmpty)
              SearchSuggestions(
                suggestions: searchSuggestions,
                topPosition: SizeConfig.buttonHeight + SizeConfig.widthPercent(2) * 2, // ✅ Responsive top position (button height + padding)
                onSuggestionTap: _handleSuggestionTap,
                searchQuery: _textController.text,
              ),
            
            // ZoomBar or Toolbar at bottom based on swap setting
            if (!isFullScreen)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: _swapBarPositions
                    ? // When swapped: Toolbar at bottom with background
                      Container(
                        decoration: BoxDecoration(
                          color: BrowserColors.getScaffoldBackground(isDarkMode),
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
                          onHome: () async {
                            final homepageCubit = context.read<HomepageCubit>();
                            await homepageCubit.loadHomepage();
                            final state = homepageCubit.state;
                            state.maybeWhen(
                              loaded: (url) {
                                webViewController?.loadUrl(urlRequest: URLRequest(url: WebUri(url)));
                                setState(() {
                                  _textController.text = url;
                                });
                              },
                              orElse: () {},
                            );
                          },
                          onBookmarks: () async {
                            final title = await webViewController?.getTitle();
                            final url = (await webViewController?.getUrl())?.toString();
                            if (title != null && url != null) {
                              Navigator.pushNamed(
                                context,
                                '/bookmarks',
                                arguments: {'title': title, 'url': url},
                              );
                            }
                          },
                          onReload: () => webViewController?.reload(),
                          onBack: () async {
                            if (await webViewController?.canGoBack() ?? false) {
                              webViewController?.goBack();
                            }
                          },
                          onForward: () async {
                            if (await webViewController?.canGoForward() ?? false) {
                              webViewController?.goForward();
                            }
                          },
                          onMore: () async {
                            final title = await webViewController?.getTitle();
                            final url = (await webViewController?.getUrl())?.toString();
                            showOptions(
                              context, 
                              title, 
                              url,
                              currentDeviceType,
                              _switchDeviceView,
                              webViewController,
                              onUrlSelected: (selectedUrl) {
                                navigateToUrl(selectedUrl);
                              },
                              onFullscreenToggle: () async {
                                setState(() => isFullScreen = !isFullScreen);
                                await AppStateService.saveFullScreenState(isFullScreen);
                              },
                            );
                          },
                          onSettings: () => showOptionSetting(context),
                          onTabs: () async {
                            final title = await webViewController?.getTitle();
                            final url = (await webViewController?.getUrl())?.toString();
                            final screenshot = await webViewController?.takeScreenshot() as Uint8List;
                            if (!mounted) return;
                            final int id = tabId ?? 1;

                            context.read<TabCubit>().addOrUpdateTab(
                              id,
                              thumbnail: screenshot,
                              url: url ?? "",
                              title: title ?? "",
                            );

                            Navigator.pushNamed(context, '/tab');
                          },
                          onDownloads: () {
                            Navigator.pushNamed(context, '/downloads');
                          },
                          onHistory: () {
                            Navigator.pushNamed(context, '/history');
                          },
                          onDesktopView: () {
                            _switchDeviceView(currentDeviceType == DeviceType.mobile ? DeviceType.desktop : DeviceType.mobile);
                          },
                          onShare: () async {
                            final url = (await webViewController?.getUrl())?.toString();
                            final title = await webViewController?.getTitle();
                            if (url != null) {
                              await Share.share(
                                url,
                                subject: title ?? 'Shared from Browser',
                              );
                            }
                          },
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
          ],
        ),
      ),
    ), 
    );
  }
   Future<bool> _onWillPop() async {
  // 1️⃣ Nếu đang mở suggestions → Đóng suggestions
  if (isSearchFocused || (isTyping && searchSuggestions.isNotEmpty)) {
    setState(() {
      isTyping = false;
      searchSuggestions = [];
      isSearchFocused = false;
    });
    FocusScope.of(context).unfocus();
    return false; // Không thoát
  }

  // 2️⃣ Nếu WebView có thể back → Back trong WebView
  if (webViewController != null) {
    final canGoBack = await webViewController!.canGoBack();
    if (canGoBack) {
      await webViewController!.goBack();
      return false; // Không thoát
    }
  }

  // 3️⃣ Nếu không thể back → Hiển thị "Nhấn lại để thoát"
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
  await _handleTabSavingOnExit();
  // 4️⃣ Nhấn lần 2 trong 2 giây → Ẩn app về màn hình chính
  await SystemChannels.platform.invokeMethod('SystemNavigator.pop');
  return true; // ✅ Cho phép pop
}

}
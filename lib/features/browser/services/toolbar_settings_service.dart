import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

class ToolbarSettingsService {
  static const String _showHomeKey = 'toolbar_show_home';
  static const String _showBookmarksKey = 'toolbar_show_bookmarks';
  static const String _showHistoryKey = 'toolbar_show_history';
  static const String _showReloadKey = 'toolbar_show_reload';
  static const String _showDesktopViewKey = 'toolbar_show_desktop_view';
  static const String _showShareKey = 'toolbar_show_share';
  static const String _showDownloadsKey = 'toolbar_show_downloads';
  
  // Fullscreen button settings
  static const String _hideFullScreenButtonKey = 'fullscreen_hide_button';
  static const String _smallerFullScreenButtonKey = 'fullscreen_smaller_button';
  static const String _placeAtTheTopKey = 'fullscreen_place_at_top';
  static const String _placeOnTheLeftKey = 'fullscreen_place_on_left';
  
  // Portrait mode settings
  static const String _swapBarPositionsKey = 'portrait_swap_bar_positions';
  static const String _showAddressBarKey = 'portrait_show_address_bar';
  static const String _showZoomBarKey = 'portrait_show_zoom_bar';

  // Stream controller để thông báo thay đổi cài đặt
  final StreamController<Map<String, bool>> _settingsController = 
      StreamController<Map<String, bool>>.broadcast();
  
  Stream<Map<String, bool>> get settingsStream => _settingsController.stream;

  // Singleton pattern
  static ToolbarSettingsService? _instance;
  static ToolbarSettingsService get instance {
    _instance ??= ToolbarSettingsService._();
    return _instance!;
  }
  ToolbarSettingsService._();

  // Getters for button visibility settings
  Future<bool> get showHome => _getBool(_showHomeKey, defaultValue: true);
  Future<bool> get showBookmarks => _getBool(_showBookmarksKey, defaultValue: true);
  Future<bool> get showHistory => _getBool(_showHistoryKey, defaultValue: true);
  Future<bool> get showReload => _getBool(_showReloadKey, defaultValue: true);
  Future<bool> get showDesktopView => _getBool(_showDesktopViewKey, defaultValue: true);
  Future<bool> get showShare => _getBool(_showShareKey, defaultValue: true);
  Future<bool> get showDownloads => _getBool(_showDownloadsKey, defaultValue: true);
  
  // Getters for fullscreen button settings
  Future<bool> get hideFullScreenButton => _getBool(_hideFullScreenButtonKey, defaultValue: false);
  Future<bool> get smallerFullScreenButton => _getBool(_smallerFullScreenButtonKey, defaultValue: true);
  Future<bool> get placeAtTheTop => _getBool(_placeAtTheTopKey, defaultValue: false);
  Future<bool> get placeOnTheLeft => _getBool(_placeOnTheLeftKey, defaultValue: false);
  
  // Getters for portrait mode settings
  Future<bool> get swapBarPositions => _getBool(_swapBarPositionsKey, defaultValue: false);
  Future<bool> get showAddressBar => _getBool(_showAddressBarKey, defaultValue: true);
  Future<bool> get showZoomBar => _getBool(_showZoomBarKey, defaultValue: true);

  // Setters for button visibility settings
  Future<void> setShowHome(bool value) async {
    await _setBool(_showHomeKey, value);
    _notifySettingsChanged();
  }
  
  Future<void> setShowBookmarks(bool value) async {
    await _setBool(_showBookmarksKey, value);
    _notifySettingsChanged();
  }
  
  Future<void> setShowHistory(bool value) async {
    await _setBool(_showHistoryKey, value);
    _notifySettingsChanged();
  }
  
  Future<void> setShowReload(bool value) async {
    await _setBool(_showReloadKey, value);
    _notifySettingsChanged();
  }
  
  Future<void> setShowDesktopView(bool value) async {
    await _setBool(_showDesktopViewKey, value);
    _notifySettingsChanged();
  }
  
  Future<void> setShowShare(bool value) async {
    await _setBool(_showShareKey, value);
    _notifySettingsChanged();
  }
  
  Future<void> setShowDownloads(bool value) async {
    await _setBool(_showDownloadsKey, value);
    _notifySettingsChanged();
  }
  
  // Setters for fullscreen button settings
  Future<void> setHideFullScreenButton(bool value) async {
    await _setBool(_hideFullScreenButtonKey, value);
    _notifySettingsChanged();
  }
  
  Future<void> setSmallerFullScreenButton(bool value) async {
    await _setBool(_smallerFullScreenButtonKey, value);
    _notifySettingsChanged();
  }
  
  Future<void> setPlaceAtTheTop(bool value) async {
    await _setBool(_placeAtTheTopKey, value);
    _notifySettingsChanged();
  }
  
  Future<void> setPlaceOnTheLeft(bool value) async {
    await _setBool(_placeOnTheLeftKey, value);
    _notifySettingsChanged();
  }
  
  // Setters for portrait mode settings
  Future<void> setSwapBarPositions(bool value) async {
    await _setBool(_swapBarPositionsKey, value);
    _notifySettingsChanged();
  }
  
  Future<void> setShowAddressBar(bool value) async {
    await _setBool(_showAddressBarKey, value);
    _notifySettingsChanged();
  }
  
  Future<void> setShowZoomBar(bool value) async {
    await _setBool(_showZoomBarKey, value);
    _notifySettingsChanged();
  }

  // Helper methods
  Future<bool> _getBool(String key, {bool defaultValue = false}) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key) ?? defaultValue;
  }

  Future<void> _setBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  // Thông báo về sự thay đổi cài đặt
  Future<void> _notifySettingsChanged() async {
    try {
      final settings = await getAllSettings();
      _settingsController.add(settings);
    } catch (e) {
      print('Error notifying settings changed: $e');
    }
  }

  // Get all settings as a map
  Future<Map<String, bool>> getAllSettings() async {
    return {
      'showHome': await showHome,
      'showBookmarks': await showBookmarks,
      'showHistory': await showHistory,
      'showReload': await showReload,
      'showDesktopView': await showDesktopView,
      'showShare': await showShare,
      'showDownloads': await showDownloads,
      'hideFullScreenButton': await hideFullScreenButton,
      'smallerFullScreenButton': await smallerFullScreenButton,
      'placeAtTheTop': await placeAtTheTop,
      'placeOnTheLeft': await placeOnTheLeft,
      'swapBarPositions': await swapBarPositions,
      'showAddressBar': await showAddressBar,
      'showZoomBar': await showZoomBar,
    };
  }

  // Reset all settings to default
  Future<void> resetToDefaults() async {
    await setShowHome(true);
    await setShowBookmarks(true);
    await setShowHistory(true);
    await setShowReload(true);
    await setShowDesktopView(true);
    await setShowShare(true);
    await setShowDownloads(true);
    await setHideFullScreenButton(false);
    await setSmallerFullScreenButton(true);
    await setPlaceAtTheTop(false);
    await setPlaceOnTheLeft(false);
    await setSwapBarPositions(false);
    await setShowAddressBar(true);
    await setShowZoomBar(true);
  }

  // Dispose stream controller
  void dispose() {
    _settingsController.close();
  }
}
import 'package:shared_preferences/shared_preferences.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/device_selector.dart';
import 'dart:convert';

class AppStateService {
  static const String _zoomLevelKey = 'zoom_level';
  static const String _deviceTypeKey = 'device_type';
  static const String _currentUrlKey = 'current_url';
  static const String _isFullScreenKey = 'is_full_screen';
  static const String _tabStateKey = 'tab_states';

  static const String _defaultTabId = 'default';

  static Future<void> saveTabState(
    String tabId, {
    String? url,
    double? zoomLevel,
    DeviceType? deviceType,
    bool? isFullScreen,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    // Get existing tab states
    final tabStatesJson = prefs.getString(_tabStateKey) ?? '{}';
    final Map<String, dynamic> tabStates = json.decode(tabStatesJson);

    // Get or create state for this tab
    final Map<String, dynamic> tabState = tabStates[tabId] ?? {};
    // Update only provided values
    if (url != null) tabState['url'] = url;
    if (zoomLevel != null) tabState['zoomLevel'] = zoomLevel;
    if (deviceType != null) tabState['deviceType'] = deviceType.name;
    if (isFullScreen != null) tabState['isFullScreen'] = isFullScreen;
    // Save back
    tabStates[tabId] = tabState;
    await prefs.setString(_tabStateKey, json.encode(tabStates));
  }

  // Load tab-specific state
  static Future<Map<String, dynamic>> getTabState(String tabId) async {
    final prefs = await SharedPreferences.getInstance();
    final tabStatesJson = prefs.getString(_tabStateKey) ?? '{}';
    final Map<String, dynamic> tabStates = json.decode(tabStatesJson);
    return tabStates[tabId] ?? {};
  }

  // Get tab-specific values with fallbacks
  static Future<String?> getTabUrl(String tabId) async {
    final tabState = await getTabState(tabId);
    return tabState['url'] as String?;
  }

  static Future<double> getTabZoomLevel(String tabId) async {
    final tabState = await getTabState(tabId);
    return (tabState['zoomLevel'] as double?) ?? 1.0;
  }

  static Future<DeviceType> getTabDeviceType(String tabId) async {
    final tabState = await getTabState(tabId);
    final deviceTypeName = tabState['deviceType'] as String? ?? 'mobile';
    return DeviceType.values.firstWhere(
      (type) => type.name == deviceTypeName,
      orElse: () => DeviceType.mobile,
    );
  }

  static Future<bool> getTabFullScreenState(String tabId) async {
    final tabState = await getTabState(tabId);
    return (tabState['isFullScreen'] as bool?) ?? false;
  }

  // Legacy methods for backward compatibility (using default tab)
  static Future<void> saveZoomLevel(double zoomLevel) async {
    await saveTabState(_defaultTabId, zoomLevel: zoomLevel);
  }

  static Future<void> saveDeviceType(DeviceType deviceType) async {
    await saveTabState(_defaultTabId, deviceType: deviceType);
  }

  static Future<void> saveCurrentUrl(String url) async {
    // Get current tab ID from TabCubit if available, otherwise use default
    await saveTabState(_defaultTabId, url: url);
  }

  static Future<void> saveFullScreenState(bool isFullScreen) async {
    await saveTabState(_defaultTabId, isFullScreen: isFullScreen);
  }

  // Legacy getters (using default tab)
  static Future<double> getZoomLevel() async {
    return await getTabZoomLevel(_defaultTabId);
  }

  static Future<DeviceType> getDeviceType() async {
    return await getTabDeviceType(_defaultTabId);
  }

  static Future<String?> getCurrentUrl() async {
    return await getTabUrl(_defaultTabId);
  }

  static Future<bool> getFullScreenState() async {
    return await getTabFullScreenState(_defaultTabId);
  }

  // Clear tab state
  static Future<void> clearTabState(String tabId) async {
    final prefs = await SharedPreferences.getInstance();
    final tabStatesJson = prefs.getString(_tabStateKey) ?? '{}';
    final Map<String, dynamic> tabStates = json.decode(tabStatesJson);

    tabStates.remove(tabId);
    await prefs.setString(_tabStateKey, json.encode(tabStates));
  }

  // Clear all saved state
  static Future<void> clearAllState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_zoomLevelKey);
    await prefs.remove(_deviceTypeKey);
    await prefs.remove(_currentUrlKey);
    await prefs.remove(_isFullScreenKey);
    await prefs.remove(_tabStateKey);
  }
}

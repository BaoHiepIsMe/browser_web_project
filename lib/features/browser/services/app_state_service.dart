import 'package:shared_preferences/shared_preferences.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/device_selector.dart';

class AppStateService {
  static const String _zoomLevelKey = 'zoom_level';
  static const String _deviceTypeKey = 'device_type';
  static const String _currentUrlKey = 'current_url';
  static const String _isFullScreenKey = 'is_full_screen';

  // Save state
  static Future<void> saveZoomLevel(double zoomLevel) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_zoomLevelKey, zoomLevel);
  }

  static Future<void> saveDeviceType(DeviceType deviceType) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_deviceTypeKey, deviceType.name);
  }

  static Future<void> saveCurrentUrl(String url) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_currentUrlKey, url);
  }

  static Future<void> saveFullScreenState(bool isFullScreen) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isFullScreenKey, isFullScreen);
  }

  // Load state
  static Future<double> getZoomLevel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_zoomLevelKey) ?? 1.0;
  }

  static Future<DeviceType> getDeviceType() async {
    final prefs = await SharedPreferences.getInstance();
    final deviceTypeName = prefs.getString(_deviceTypeKey) ?? 'mobile';
    return DeviceType.values.firstWhere(
      (type) => type.name == deviceTypeName,
      orElse: () => DeviceType.mobile,
    );
  }

  static Future<String?> getCurrentUrl() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_currentUrlKey);
  }

  static Future<bool> getFullScreenState() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isFullScreenKey) ?? false;
  }

  // Clear all saved state
  static Future<void> clearAllState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_zoomLevelKey);
    await prefs.remove(_deviceTypeKey);
    await prefs.remove(_currentUrlKey);
    await prefs.remove(_isFullScreenKey);
  }
}
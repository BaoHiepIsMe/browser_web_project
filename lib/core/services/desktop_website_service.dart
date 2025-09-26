import 'package:shared_preferences/shared_preferences.dart';

/// Callback function type for desktop website preference changes
typedef DesktopWebsiteCallback = void Function(bool enabled);

/// Service để quản lý desktop website preferences với callback support
class DesktopWebsiteService {
  static const String _keyRequestDesktop = 'request_desktop_website';
  static final List<DesktopWebsiteCallback> _listeners = [];
  
  /// Get desktop website preference
  static Future<bool> getRequestDesktopWebsite() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyRequestDesktop) ?? false;
  }

  /// Set desktop website preference and notify listeners
  static Future<void> setRequestDesktopWebsite(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyRequestDesktop, enabled);
    
    // Notify all listeners
    for (final listener in _listeners) {
      listener(enabled);
    }
  }

  /// Add listener for desktop website preference changes
  static void addListener(DesktopWebsiteCallback callback) {
    if (!_listeners.contains(callback)) {
      _listeners.add(callback);
    }
  }

  /// Remove listener
  static void removeListener(DesktopWebsiteCallback callback) {
    _listeners.remove(callback);
  }

  /// Clear all listeners
  static void clearListeners() {
    _listeners.clear();
  }
}
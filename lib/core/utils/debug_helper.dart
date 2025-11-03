import 'package:flutter/foundation.dart';
import '../services/auto_theme_service.dart';

class DebugHelper {
  static AutoThemeService? _autoThemeService;
  
  static void setAutoThemeService(AutoThemeService service) {
    _autoThemeService = service;
  }
  
  /// Debug commands để test từ console
  static Future<void> enableAutoTheme() async {
    if (_autoThemeService != null) {
      await _autoThemeService!.enableAutoTheme();
      // debugPrint('✅ Auto theme enabled via debug command');
    } else {
      debugPrint('❌ AutoThemeService not available');
    }
  }
  
  static Future<void> disableAutoTheme() async {
    if (_autoThemeService != null) {
      await _autoThemeService!.disableAutoTheme();
      // debugPrint('✅ Auto theme disabled via debug command');
    } else {
      debugPrint('❌ AutoThemeService not available');
    }
  }
  
  static void logThemeStatus() {
    if (_autoThemeService != null) {
      _autoThemeService!.logCurrentState();
    } else {
      debugPrint('❌ AutoThemeService not available');
    }
  }
  
  static Future<void> forceThemeCheck() async {
    if (_autoThemeService != null) {
      await _autoThemeService!.forceCheckTheme();
      // debugPrint('✅ Theme check forced via debug command');
    } else {
      debugPrint('❌ AutoThemeService not available');
    }
  }
}
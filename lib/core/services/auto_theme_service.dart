import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'sun_calculator_service.dart';

/// Service quản lý auto dark mode theo thời gian mặt trời lặn
class AutoThemeService extends ChangeNotifier {
  static const String _keyAutoThemeEnabled = 'auto_theme_enabled';
  static const String _keyManualThemeMode = 'manual_theme_mode';
  
  bool _isAutoThemeEnabled = false;
  ThemeMode _currentThemeMode = ThemeMode.system;
  Timer? _themeCheckTimer;
  Map<String, DateTime>? _todaySunTimes;

  /// Singleton instance
  static final AutoThemeService _instance = AutoThemeService._internal();
  factory AutoThemeService() => _instance;
  AutoThemeService._internal();

  // Getters
  bool get isAutoThemeEnabled => _isAutoThemeEnabled;
  ThemeMode get currentThemeMode => _currentThemeMode;
  Map<String, DateTime>? get todaySunTimes => _todaySunTimes;

  /// Khởi tạo service và load settings
  Future<void> initialize() async {
    await _loadSettings();
    await _updateSunTimes();
    
    if (_isAutoThemeEnabled) {
      _startAutoThemeChecking();
    }
    
    _logCurrentState();
    // debugPrint('🌅 AutoThemeService initialized - Auto: $_isAutoThemeEnabled, Theme: $_currentThemeMode');
  }

  /// In log thông tin chi tiết về trạng thái hiện tại
  void _logCurrentState() {
    final DateTime now = DateTime.now();
    final String timeString = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';
    
    // debugPrint('🎨 =========================');
    // debugPrint('🎨 THEME STATUS at $timeString');
    // debugPrint('🎨 =========================');
    // debugPrint('🎨 Auto Theme: ${_isAutoThemeEnabled ? "ENABLED" : "DISABLED"}');
    // debugPrint('🎨 Current Mode: ${_currentThemeMode.name.toUpperCase()}');
    
    if (_isAutoThemeEnabled && _todaySunTimes != null) {
      final sunrise = _todaySunTimes!['sunrise']!;
      final sunset = _todaySunTimes!['sunset']!;
      final isNight = SunCalculatorService.isNightTime(_todaySunTimes!, currentTime: now);
      final timeUntilSwitch = getTimeUntilNextThemeSwitch();
      
      // debugPrint('🌅 Sunrise: ${sunrise.hour.toString().padLeft(2, '0')}:${sunrise.minute.toString().padLeft(2, '0')}');
      // debugPrint('🌇 Sunset: ${sunset.hour.toString().padLeft(2, '0')}:${sunset.minute.toString().padLeft(2, '0')}');
      // debugPrint('🌙 Is Night: ${isNight ? "YES" : "NO"}');
      // debugPrint('⏰ Next Switch: ${timeUntilSwitch != null ? "${timeUntilSwitch.inHours}h ${timeUntilSwitch.inMinutes % 60}m" : "Unknown"}');
    }
    
    // debugPrint('🎨 =========================');
  }

  /// Load settings từ SharedPreferences
  Future<void> _loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isAutoThemeEnabled = prefs.getBool(_keyAutoThemeEnabled) ?? false;
      
      final savedThemeIndex = prefs.getInt(_keyManualThemeMode) ?? ThemeMode.system.index;
      _currentThemeMode = ThemeMode.values[savedThemeIndex];
    } catch (e) {
      debugPrint('❌ Error loading auto theme settings: $e');
    }
  }

  /// Save settings vào SharedPreferences
  Future<void> _saveSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_keyAutoThemeEnabled, _isAutoThemeEnabled);
      await prefs.setInt(_keyManualThemeMode, _currentThemeMode.index);
    } catch (e) {
      debugPrint('❌ Error saving auto theme settings: $e');
    }
  }

  /// Cập nhật thời gian mặt trời mọc/lặn cho ngày hiện tại
  Future<void> _updateSunTimes() async {
    try {
      _todaySunTimes = SunCalculatorService.calculateSunTimesVietnam();
      final sunrise = _todaySunTimes!['sunrise']!;
      final sunset = _todaySunTimes!['sunset']!;
      
      // debugPrint('🌅 Sun times updated - Sunrise: ${sunrise.hour}:${sunrise.minute.toString().padLeft(2, '0')}, Sunset: ${sunset.hour}:${sunset.minute.toString().padLeft(2, '0')}');
    } catch (e) {
      debugPrint('❌ Error updating sun times: $e');
    }
  }

  /// Bật/tắt auto theme
  Future<void> setAutoThemeEnabled(bool enabled) async {
    if (_isAutoThemeEnabled == enabled) return;
    
    _isAutoThemeEnabled = enabled;
    await _saveSettings();
    
    if (enabled) {
      await _updateSunTimes();
      _startAutoThemeChecking();
      await _checkAndUpdateTheme();
    } else {
      _stopAutoThemeChecking();
    }
    
    _logCurrentState();
    notifyListeners();
    // debugPrint('🌓 Auto theme ${enabled ? 'enabled' : 'disabled'}');
  }

  /// Set theme mode thủ công (chỉ khi auto theme bị tắt)
  Future<void> setManualThemeMode(ThemeMode mode) async {
    if (_isAutoThemeEnabled) {
      debugPrint('⚠️ Cannot set manual theme while auto theme is enabled');
      return;
    }
    
    if (_currentThemeMode == mode) return;
    
    _currentThemeMode = mode;
    await _saveSettings();
    
    _logCurrentState();
    notifyListeners();
    
    // debugPrint('🎨 Manual theme set to: $mode');
  }

  /// Bắt đầu kiểm tra auto theme
  void _startAutoThemeChecking() {
    _stopAutoThemeChecking(); // Đảm bảo không có timer cũ
    
    // Kiểm tra mỗi phút
    _themeCheckTimer = Timer.periodic(const Duration(minutes: 1), (timer) {
      _checkAndUpdateTheme();
      
      // Log trạng thái mỗi 10 phút
      final now = DateTime.now();
      if (now.minute % 10 == 0) {
        _logCurrentState();
      }
    });
    
    // debugPrint('⏰ Auto theme checking started');
  }

  /// Dừng kiểm tra auto theme
  void _stopAutoThemeChecking() {
    _themeCheckTimer?.cancel();
    _themeCheckTimer = null;
    // debugPrint('⏰ Auto theme checking stopped');
  }

  /// Kiểm tra và cập nhật theme theo thời gian mặt trời
  Future<void> _checkAndUpdateTheme() async {
    if (!_isAutoThemeEnabled || _todaySunTimes == null) return;
    
    try {
      final DateTime now = DateTime.now();
      
      // Kiểm tra xem có cần cập nhật sun times không (qua ngày mới)
      final DateTime sunrise = _todaySunTimes!['sunrise']!;
      if (now.day != sunrise.day || now.month != sunrise.month || now.year != sunrise.year) {
        await _updateSunTimes();
      }
      
      // Xác định theme mode dựa trên thời gian
      final bool isNight = SunCalculatorService.isNightTime(_todaySunTimes!, currentTime: now);
      final ThemeMode newThemeMode = isNight ? ThemeMode.dark : ThemeMode.light;
      
      // Cập nhật nếu theme mode thay đổi
      if (_currentThemeMode != newThemeMode) {
        _currentThemeMode = newThemeMode;
        await _saveSettings();
        notifyListeners();
        
        final String timeString = '${now.hour}:${now.minute.toString().padLeft(2, '0')}';
        // debugPrint('🌓 Auto theme switched to ${isNight ? 'dark' : 'light'} mode at $timeString');
        
        // Log chi tiết khi có thay đổi
        _logCurrentState();
      }
    } catch (e) {
      debugPrint('❌ Error checking and updating theme: $e');
    }
  }

  /// Lấy thời gian còn lại đến khi chuyển theme tiếp theo
  Duration? getTimeUntilNextThemeSwitch() {
    if (!_isAutoThemeEnabled || _todaySunTimes == null) return null;
    
    try {
      return SunCalculatorService.timeUntilNextSwitch(_todaySunTimes!);
    } catch (e) {
      debugPrint('❌ Error calculating time until next switch: $e');
      return null;
    }
  }

  /// Lấy thông tin chi tiết về auto theme
  Map<String, dynamic> getAutoThemeInfo() {
    if (!_isAutoThemeEnabled || _todaySunTimes == null) {
      return {
        'enabled': _isAutoThemeEnabled,
        'currentTheme': _currentThemeMode.name,
      };
    }
    
    final DateTime sunrise = _todaySunTimes!['sunrise']!;
    final DateTime sunset = _todaySunTimes!['sunset']!;
    final Duration? timeUntilSwitch = getTimeUntilNextThemeSwitch();
    final bool isCurrentlyNight = SunCalculatorService.isNightTime(_todaySunTimes!);
    
    return {
      'enabled': _isAutoThemeEnabled,
      'currentTheme': _currentThemeMode.name,
      'isNight': isCurrentlyNight,
      'sunrise': '${sunrise.hour}:${sunrise.minute.toString().padLeft(2, '0')}',
      'sunset': '${sunset.hour}:${sunset.minute.toString().padLeft(2, '0')}',
      'nextSwitchIn': timeUntilSwitch != null 
          ? '${timeUntilSwitch.inHours}h ${timeUntilSwitch.inMinutes % 60}m'
          : null,
    };
  }

  /// Force check theme ngay lập tức (để test)
  Future<void> forceCheckTheme() async {
    await _updateSunTimes();
    await _checkAndUpdateTheme();
    _logCurrentState();
  }

  /// In log chi tiết về trạng thái hiện tại (public method)
  void logCurrentState() {
    _logCurrentState();
  }

  /// Bật auto theme ngay lập tức (method tiện ích)
  Future<void> enableAutoTheme() async {
    // debugPrint('🔄 Enabling auto theme...');
    await setAutoThemeEnabled(true);
  }

  /// Tắt auto theme và chuyển về system mode
  Future<void> disableAutoTheme() async {
    // debugPrint('🔄 Disabling auto theme...');
    await setAutoThemeEnabled(false);
    await setManualThemeMode(ThemeMode.system);
  }

  @override
  void dispose() {
    _stopAutoThemeChecking();
    super.dispose();
  }
}
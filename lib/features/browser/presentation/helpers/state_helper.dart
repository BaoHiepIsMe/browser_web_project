import 'package:flutter/material.dart';
import 'package:browser_web_project/features/browser/services/toolbar_settings_service.dart';
import 'package:browser_web_project/features/browser/services/app_state_service.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/device_selector.dart';
import 'package:browser_web_project/core/services/desktop_website_service.dart';

class StateHelper {
  /// Load portrait settings from ToolbarSettingsService
  static Future<Map<String, bool>> loadPortraitSettings() async {
    try {
      final settings = await ToolbarSettingsService.instance.getAllSettings();
      return {
        'showAddressBar': settings['showAddressBar'] ?? true,
        'showZoomBar': settings['showZoomBar'] ?? true,
        'swapBarPositions': settings['swapBarPositions'] ?? false,
      };
    } catch (e) {
      debugPrint('❌ Failed to load portrait settings: $e');
      return {
        'showAddressBar': true,
        'showZoomBar': true,
        'swapBarPositions': false,
      };
    }
  }

  /// Save tab state
  static Future<void> saveTabState({
    required String tabId,
    String? url,
    double? zoomLevel,
    DeviceType? deviceType,
  }) async {
    await AppStateService.saveTabState(
      tabId,
      url: url,
      zoomLevel: zoomLevel,
      deviceType: deviceType,
    );
  }

  /// Load saved URL from tab
  static Future<String?> loadSavedUrl(String tabId) async {
    try {
      return await AppStateService.getTabUrl(tabId);
    } catch (e) {
      debugPrint('❌ Failed to load saved URL: $e');
      return null;
    }
  }

  /// Load saved zoom level from tab
  static Future<double?> loadSavedZoom(String tabId) async {
    try {
      return await AppStateService.getTabZoomLevel(tabId);
    } catch (e) {
      debugPrint('❌ Failed to load saved zoom: $e');
      return null;
    }
  }

  /// Load saved device type from tab
  static Future<DeviceType?> loadSavedDeviceType(String tabId) async {
    try {
      return await AppStateService.getTabDeviceType(tabId);
    } catch (e) {
      debugPrint('❌ Failed to load saved device type: $e');
      return null;
    }
  }

  /// Save fullscreen state
  static Future<void> saveFullScreenState(bool isFullScreen) async {
    await AppStateService.saveFullScreenState(isFullScreen);
  }

  /// Load fullscreen state
  static Future<bool> loadFullScreenState() async {
    return await AppStateService.getFullScreenState();
  }

  /// Update desktop website preference
  static Future<void> updateDesktopWebsitePreference(DeviceType deviceType) async {
    await DesktopWebsiteService.setRequestDesktopWebsite(
      deviceType == DeviceType.desktop,
    );
  }

  /// Get current desktop website preference
  static Future<bool> getDesktopWebsitePreference() async {
    return await DesktopWebsiteService.getRequestDesktopWebsite();
  }
}

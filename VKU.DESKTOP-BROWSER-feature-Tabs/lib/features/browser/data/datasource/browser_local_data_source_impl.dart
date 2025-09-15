import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:browser_web_project/features/browser/data/model/browser_model.dart';
import 'package:browser_web_project/features/browser/data/datasource/browser_local_data_source.dart';

class BrowserLocalDataSourceImpl implements BrowserLocalDataSource {
  static const String _browserStateKey = 'browser_state';
  static const String _zoomLevelKey = 'zoom_level';
  static const String _urlKey = 'url';
  static const String _titleKey = 'title';
  static const String _isLoadingKey = 'is_loading';
  static const String _progressKey = 'progress';
  static const String _canGoBackKey = 'can_go_back';
  static const String _canGoForwardKey = 'can_go_forward';
  static const String _isFullScreenKey = 'is_full_screen';

  @override
  Future<BrowserModel> getBrowserInfo() async {
    final prefs = await SharedPreferences.getInstance();
    
    final url = prefs.getString(_urlKey) ?? 'https://www.google.com';
    final title = prefs.getString(_titleKey) ?? '';
    final zoomLevel = prefs.getDouble(_zoomLevelKey) ?? 1.0;
    final isLoading = prefs.getBool(_isLoadingKey) ?? false;
    final progress = prefs.getInt(_progressKey) ?? 0;
    final canGoBack = prefs.getBool(_canGoBackKey) ?? false;
    final canGoForward = prefs.getBool(_canGoForwardKey) ?? false;
    final isFullScreen = prefs.getBool(_isFullScreenKey) ?? false;

    return BrowserModel(
      url: url,
      title: title,
      zoomLevel: zoomLevel,
      isLoading: isLoading,
      progress: progress,
      canGoBack: canGoBack,
      canGoForward: canGoForward,
      isFullScreen: isFullScreen,
    );
  }

  @override
  Future<void> setZoomLevel(double zoomLevel) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_zoomLevelKey, zoomLevel);
  }

  @override
  Future<void> setUrl(String url) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_urlKey, url);
  }

  @override
  Future<void> setTitle(String title) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_titleKey, title);
  }

  @override
  Future<void> setLoading(bool isLoading) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoadingKey, isLoading);
  }

  @override
  Future<void> setProgress(int progress) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_progressKey, progress);
  }

  @override
  Future<void> setCanGoBack(bool canGoBack) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_canGoBackKey, canGoBack);
  }

  @override
  Future<void> setCanGoForward(bool canGoForward) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_canGoForwardKey, canGoForward);
  }

  @override
  Future<void> setFullScreen(bool isFullScreen) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isFullScreenKey, isFullScreen);
  }

  @override
  Future<void> updateBrowserState(BrowserModel browserModel) async {
    final prefs = await SharedPreferences.getInstance();
    
    await prefs.setString(_urlKey, browserModel.url);
    await prefs.setString(_titleKey, browserModel.title);
    await prefs.setDouble(_zoomLevelKey, browserModel.zoomLevel);
    await prefs.setBool(_isLoadingKey, browserModel.isLoading);
    await prefs.setInt(_progressKey, browserModel.progress);
    await prefs.setBool(_canGoBackKey, browserModel.canGoBack);
    await prefs.setBool(_canGoForwardKey, browserModel.canGoForward);
    await prefs.setBool(_isFullScreenKey, browserModel.isFullScreen);
  }
}
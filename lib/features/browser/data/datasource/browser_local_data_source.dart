import 'package:browser_web_project/features/browser/data/model/browser_model.dart';

abstract class BrowserLocalDataSource {
  Future<BrowserModel> getBrowserInfo();
  Future<void> setZoomLevel(double zoomLevel);
  Future<void> setUrl(String url);
  Future<void> setTitle(String title);
  Future<void> setLoading(bool isLoading);
  Future<void> setProgress(int progress);
  Future<void> setCanGoBack(bool canGoBack);
  Future<void> setCanGoForward(bool canGoForward);
  Future<void> setFullScreen(bool isFullScreen);
  Future<void> updateBrowserState(BrowserModel browserModel);
}

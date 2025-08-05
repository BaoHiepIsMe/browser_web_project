import 'package:browser_web_project/features/browser/domain/entities/browser_entity.dart';
import 'package:browser_web_project/features/browser/domain/repositories/browser_repository.dart';
import 'package:browser_web_project/features/browser/data/datasource/browser_local_data_source.dart';
import 'package:browser_web_project/features/browser/data/model/browser_model.dart';

class BrowserRepositoryImpl implements BrowserRepository {
  final BrowserLocalDataSource localDataSource;

  BrowserRepositoryImpl(this.localDataSource);

  @override
  Future<BrowserEntity> getBrowserInfo() async {
    final browserModel = await localDataSource.getBrowserInfo();
    return browserModel;
  }

  @override
  Future<void> setZoomLevel(double zoomLevel) async {
    await localDataSource.setZoomLevel(zoomLevel);
  }

  @override
  Future<void> setUrl(String url) async {
    await localDataSource.setUrl(url);
  }

  @override
  Future<void> setTitle(String title) async {
    await localDataSource.setTitle(title);
  }

  @override
  Future<void> setLoading(bool isLoading) async {
    await localDataSource.setLoading(isLoading);
  }

  @override
  Future<void> setProgress(int progress) async {
    await localDataSource.setProgress(progress);
  }

  @override
  Future<void> setCanGoBack(bool canGoBack) async {
    await localDataSource.setCanGoBack(canGoBack);
  }

  @override
  Future<void> setCanGoForward(bool canGoForward) async {
    await localDataSource.setCanGoForward(canGoForward);
  }

  @override
  Future<void> setFullScreen(bool isFullScreen) async {
    await localDataSource.setFullScreen(isFullScreen);
  }

  @override
  Future<void> updateBrowserState(BrowserEntity browserEntity) async {
    final browserModel = BrowserModel.fromEntity(browserEntity);
    await localDataSource.updateBrowserState(browserModel);
  }
}

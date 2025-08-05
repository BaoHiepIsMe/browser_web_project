import 'package:browser_web_project/features/browser/domain/repositories/browser_repository.dart';

class SetZoomLevelUseCase {
  final BrowserRepository repository;

  SetZoomLevelUseCase(this.repository);

  Future<void> call(double zoomLevel) async {
    await repository.setZoomLevel(zoomLevel);
  }
} 
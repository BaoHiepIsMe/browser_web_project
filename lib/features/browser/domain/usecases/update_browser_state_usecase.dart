import 'package:browser_web_project/features/browser/domain/entities/browser_entity.dart';
import 'package:browser_web_project/features/browser/domain/repositories/browser_repository.dart';

class UpdateBrowserStateUseCase {
  final BrowserRepository repository;

  UpdateBrowserStateUseCase(this.repository);

  Future<void> call(BrowserEntity browserEntity) async {
    await repository.updateBrowserState(browserEntity);
  }
} 
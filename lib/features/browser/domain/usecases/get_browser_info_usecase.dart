import 'package:browser_web_project/features/browser/domain/entities/browser_entity.dart';
import 'package:browser_web_project/features/browser/domain/repositories/browser_repository.dart';

class GetBrowserInfoUseCase {
  final BrowserRepository repository;

  GetBrowserInfoUseCase(this.repository);

  Future<BrowserEntity> call() async {
    return await repository.getBrowserInfo();
  }
} 
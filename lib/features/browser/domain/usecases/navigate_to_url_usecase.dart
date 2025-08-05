import 'package:browser_web_project/features/browser/domain/repositories/browser_repository.dart';

class NavigateToUrlUseCase {
  final BrowserRepository repository;

  NavigateToUrlUseCase(this.repository);

  Future<void> call(String url) async {
    final formattedUrl = url.startsWith("http") ? url : "https://$url";
    await repository.setUrl(formattedUrl);
  }
} 
import 'package:browser_web_project/features/download/domain/repositories/image_download_repository.dart';

class RequestStoragePermissionUseCase {
  final ImageDownloadRepository repository;

  RequestStoragePermissionUseCase(this.repository);

  Future<bool> call() async {
    return await repository.requestStoragePermission();
  }
}

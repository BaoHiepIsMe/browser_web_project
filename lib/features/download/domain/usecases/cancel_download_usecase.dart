import 'package:browser_web_project/features/download/domain/repositories/download_repository.dart';

class CancelDownloadUseCase {
  final DownloadRepository repository;

  CancelDownloadUseCase(this.repository);

  Future<void> call(String id) async {
    return await repository.cancelDownload(id);
  }
}

import 'package:browser_web_project/features/download/domain/repositories/download_repository.dart';

class PauseDownloadUseCase {
  final DownloadRepository repository;

  PauseDownloadUseCase(this.repository);

  Future<void> call(String id) async {
    return await repository.pauseDownload(id);
  }
}

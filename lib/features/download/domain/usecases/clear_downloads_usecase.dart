import 'package:browser_web_project/features/download/domain/repositories/download_repository.dart';

class ClearDownloadsUseCase {
  final DownloadRepository repository;

  ClearDownloadsUseCase(this.repository);

  Future<void> call() async {
    return await repository.clearDownloads();
  }
}

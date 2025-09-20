import 'package:browser_web_project/features/download/domain/entities/download_entity.dart';
import 'package:browser_web_project/features/download/domain/repositories/download_repository.dart';

class AddDownloadUseCase {
  final DownloadRepository repository;

  AddDownloadUseCase(this.repository);

  Future<DownloadEntity> call(
    DownloadEntity download,
    Function(int progress) onProgress,
    Function(int filesize) onFileSize,
    Function(int downloadedBytes) onDownloadedBytes,
  ) async {
    return await repository.addDownload(
      download,
      onProgress,
      onFileSize,
      onDownloadedBytes,
    );
  }
}

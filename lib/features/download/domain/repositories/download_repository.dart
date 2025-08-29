import 'package:browser_web_project/features/download/domain/entities/download_entity.dart';

abstract class DownloadRepository {
  Future<List<DownloadEntity>> getDownloads();
  Future<DownloadEntity> addDownload(
    DownloadEntity download,
    Function(int progress) onProgress,
    Function(int fileSize) onFileSize,
    Function(int downloadBytes) onDownloadBytes,
  );
  Future<DownloadEntity> updateDownload(DownloadEntity download);
  Future<void> removeDownload(String id);
  Future<void> clearDownloads();
  Future<void> pauseDownload(
    String id
  );
  Future<void> resumeDownload(
    String id,
    Function(int progress) onProgress,
    Function(int fileSize) onFileSize,
    Function(int downloadBytes) onDownloadBytes,
  );
  Future<void> cancelDownload(String id);
}

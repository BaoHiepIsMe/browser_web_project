import 'package:browser_web_project/features/download/domain/entities/download_entity.dart';

abstract class DownloadRepository {
  Future<List<DownloadEntity>> getDownloads();
  Future<DownloadEntity> addDownload(DownloadEntity download);
  Future<DownloadEntity> updateDownload(DownloadEntity download);
  Future<void> removeDownload(String id);
  Future<void> clearDownloads();
  Future<void> pauseDownload(String id);
  Future<void> resumeDownload(String id);
  Future<void> cancelDownload(String id);
}

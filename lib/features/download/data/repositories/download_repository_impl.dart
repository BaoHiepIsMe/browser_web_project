import 'package:browser_web_project/features/download/data/services/download_service.dart';
import 'package:browser_web_project/features/download/domain/entities/download_entity.dart';
import 'package:browser_web_project/features/download/domain/repositories/download_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class DownloadRepositoryImpl implements DownloadRepository {
  final DownloadService _downloadService;
  final SharedPreferences _prefs;

  DownloadRepositoryImpl(this._downloadService, this._prefs);

  @override
  Future<List<DownloadEntity>> getDownloads() async {
    final downloadsJson = _prefs.getStringList('downloads') ?? [];
    return downloadsJson
        .map((json) => DownloadEntity.fromJson(jsonDecode(json)))
        .toList();
  }

  @override
  Future<DownloadEntity> addDownload(DownloadEntity download) async {
    final downloads = await getDownloads();
    downloads.add(download);
    await _saveDownloads(downloads);
    return download;
  }

  @override
  Future<DownloadEntity> updateDownload(DownloadEntity download) async {
    final downloads = await getDownloads();
    final index = downloads.indexWhere((d) => d.id == download.id);
    if (index != -1) {
      downloads[index] = download;
      await _saveDownloads(downloads);
    }
    return download;
  }

  @override
  Future<void> removeDownload(String id) async {
    final downloads = await getDownloads();
    downloads.removeWhere((d) => d.id == id);
    await _saveDownloads(downloads);
  }

  @override
  Future<void> clearDownloads() async {
    await _prefs.remove('downloads');
  }

  @override
  Future<void> pauseDownload(String id) async {
    final downloads = await getDownloads();
    final index = downloads.indexWhere((d) => d.id == id);
    if (index != -1) {
      final download = downloads[index];
      downloads[index] = download.copyWith(status: DownloadStatus.paused);
      await _saveDownloads(downloads);
    }
  }

  @override
  Future<void> resumeDownload(String id) async {
    final downloads = await getDownloads();
    final index = downloads.indexWhere((d) => d.id == id);
    if (index != -1) {
      final download = downloads[index];
      downloads[index] = download.copyWith(status: DownloadStatus.downloading);
      await _saveDownloads(downloads);
    }
  }

  @override
  Future<void> cancelDownload(String id) async {
    final downloads = await getDownloads();
    final index = downloads.indexWhere((d) => d.id == id);
    if (index != -1) {
      final download = downloads[index];
      downloads[index] = download.copyWith(status: DownloadStatus.cancelled);
      await _saveDownloads(downloads);
    }
  }

  /// Start a new download
  Future<DownloadEntity> startDownload({
    required String url,
    required String fileName,
    required Function(int progress) onProgress,
    required Function(String error) onError,
  }) async {
    // Create download entity
    final download = DownloadEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      fileName: fileName,
      url: url,
      filePath: '',
      fileSize: 0,
      status: DownloadStatus.downloading,
      createdAt: DateTime.now(),
      progress: 0,
    );

    // Add to repository
    await addDownload(download);

    // Start actual download
    final result = await _downloadService.downloadFile(
      source: url,
      fileName: fileName,
      onProgress: (progress) {
        onProgress(progress);
        _updateDownloadProgress(download.id, progress);
      },
      onError: (error) {
        onError(error);
        _updateDownloadStatus(download.id, DownloadStatus.failed, error);
      },
    );

    if (result['success']) {
      // Update download with success info
      final updatedDownload = download.copyWith(
        status: DownloadStatus.completed,
        filePath: result['filePath'],
        fileSize: result['fileSize'],
        completedAt: DateTime.now(),
        progress: 100,
      );
      await updateDownload(updatedDownload);
      return updatedDownload;
    } else {
      // Update download with error info
      final failedDownload = download.copyWith(
        status: DownloadStatus.failed,
        errorMessage: result['error'],
      );
      await updateDownload(failedDownload);
      return failedDownload;
    }
  }

  /// Update download progress
  Future<void> _updateDownloadProgress(String id, int progress) async {
    final downloads = await getDownloads();
    final index = downloads.indexWhere((d) => d.id == id);
    if (index != -1) {
      final download = downloads[index];
      downloads[index] = download.copyWith(progress: progress);
      await _saveDownloads(downloads);
    }
  }

  /// Update download status
  Future<void> _updateDownloadStatus(String id, DownloadStatus status, [String? errorMessage]) async {
    final downloads = await getDownloads();
    final index = downloads.indexWhere((d) => d.id == id);
    if (index != -1) {
      final download = downloads[index];
      downloads[index] = download.copyWith(
        status: status,
        errorMessage: errorMessage,
        completedAt: status == DownloadStatus.completed ? DateTime.now() : null,
      );
      await _saveDownloads(downloads);
    }
  }

  /// Save downloads to shared preferences
  Future<void> _saveDownloads(List<DownloadEntity> downloads) async {
    final downloadsJson = downloads
        .map((download) => jsonEncode(download.toJson()))
        .toList();
    await _prefs.setStringList('downloads', downloadsJson);
  }
}

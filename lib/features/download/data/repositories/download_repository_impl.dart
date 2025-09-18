import 'package:browser_web_project/features/download/data/services/download_service.dart';
import 'package:browser_web_project/features/download/domain/entities/download_entity.dart';
import 'package:browser_web_project/features/download/domain/repositories/download_repository.dart';
import 'package:flutter/foundation.dart';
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
  Future<DownloadEntity> addDownload(
    DownloadEntity download,
    Function(int progress) onProgress,
    Function(int filesize) onFileSize,
    Function(int downloadedBytes) onDownloadedBytes,
  ) async {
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
    final i = downloads.indexWhere((d) => d.id == id);
    if (i == -1) return;

    // DỪNG request thật sự
    _downloadService.pauseDownload(id);
    debugPrint('pauseDownload: $id');
    debugPrint('Current downloads: $downloads');
    downloads[i] = downloads[i].copyWith(status: DownloadStatus.paused);
    await _saveDownloads(downloads);
  }

  @override
  Future<void> resumeDownload(
    String id,
    Function(int progress) onProgress,
    Function(int filesize) onFileSize,
    Function(int downloadedBytes) onDownloadedBytes,
  ) async {
    final downloads = await getDownloads();
    final i = downloads.indexWhere((d) => d.id == id);
    if (i == -1) return;
    final d = downloads[i];

    // gọi lại downloadFile với cùng id + filePath để resume
    downloads[i] = d.copyWith(status: DownloadStatus.downloading);
    await _saveDownloads(downloads);

    await _updateDownloadProgress(d.id, d.progress ?? 0);

    _downloadService.downloadFile(
      downloadId: d.id,
      source: d.url,
      fileName: d.fileName,
      onProgress: (p, r, real) async {
        debugPrint('Download progress: $p%');
        await _updateDownloadProgress(d.id, p);
        onProgress(p);
      },
      onFileSize: (fileSize) {
        final sizeMB = (fileSize / (1024 * 1024)).toStringAsFixed(2);
        debugPrint("File size: $sizeMB MB");
        onFileSize(fileSize);
        // Update file size in cubit
        // You can implement a similar method to update file size if needed
      },
      onDownloadedBytes: (downloadedBytes) {
        final downloadedMB = (downloadedBytes / (1024 * 1024)).toStringAsFixed(
          2,
        );
        debugPrint("Downloaded: $downloadedMB MB");
        onDownloadedBytes(downloadedBytes);
      },
      onError: (err) async {
        await _updateDownloadStatus(d.id, DownloadStatus.failed, err);
      },
    );
  }

  @override
  Future<void> cancelDownload(String id) async {
    final downloads = await getDownloads();
    final index = downloads.indexWhere((d) => d.id == id);
    if (index == -1) return;

    final download = downloads[index];

    // 1. Hủy download đang chạy
    await _downloadService.cancelDownload(
      id,
      deleteFile: true,
    ); // hoặc false nếu muốn giữ file

    // 2. Cập nhật trạng thái
    downloads[index] = download.copyWith(status: DownloadStatus.cancelled);

    // 3. Lưu lại
    await _saveDownloads(downloads);

    debugPrint("Download $id cancelled");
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
  Future<void> _updateDownloadStatus(
    String id,
    DownloadStatus status, [
    String? errorMessage,
  ]) async {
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
    final downloadsJson =
        downloads.map((download) => jsonEncode(download.toJson())).toList();
    await _prefs.setStringList('downloads', downloadsJson);
  }
}

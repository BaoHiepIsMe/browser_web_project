import 'package:flutter/material.dart';
import 'package:browser_web_project/features/download/data/services/download_service.dart';
import 'package:browser_web_project/features/download/domain/entities/download_entity.dart';
import 'package:browser_web_project/features/download/presentation/widget/download_dialog.dart';
import 'package:browser_web_project/features/download/presentation/cubits/download_cubit.dart';
import 'dart:convert'; // Import for UTF-8 decoding

class DownloadManager {
  final DownloadService _downloadService;
  final DownloadCubit? _downloadCubit;

  DownloadManager(this._downloadService, {DownloadCubit? downloadCubit})
    : _downloadCubit = downloadCubit;

  /// Show download dialog and handle download process
  Future<bool> handleDownloadRequest({
    required BuildContext context,
    required String url,
    String? fileName,
  }) async {
    // Extract filename from URL if not provided
    final extractedFileName = fileName ?? _extractFileNameFromUrl(url);

    // Show download confirmation dialog
    final result = await showDialog<DownloadEntity>(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => DownloadDialog(
            url: url,
            fileName: extractedFileName,
            onDownloadStart: (download) => _startDownload(download, context),
          ),
    );

    if (result != null) {
      // Download was started, show notification
      debugPrint('Download started: ${result.fileName}');
      return true;
    } else {
      debugPrint('Download cancelled');
      return false;
    }
  }

  /// Extract filename from URL
  String _extractFileNameFromUrl(String url) {
    try {
      final uri = Uri.parse(url);
      final pathSegments = uri.pathSegments;
      if (pathSegments.isNotEmpty) {
        final lastSegment = pathSegments.last;
        if (lastSegment.contains('.')) {
          // Decode the URL-encoded filename
          try {
            return Uri.decodeComponent(lastSegment);
          } catch (e) {
            debugPrint('Failed to URI decode filename from path: $e');
            try {
              // Try to decode as UTF-8
              final bytes = lastSegment.codeUnits;
              return utf8.decode(bytes, allowMalformed: true);
            } catch (e) {
              debugPrint('Failed to UTF-8 decode filename from path: $e');
              return lastSegment;
            }
          }
        }
      }

      // If no filename found in path, try to get it from query parameters
      final queryParams = uri.queryParameters;
      if (queryParams.containsKey('filename')) {
        final rawFilename = queryParams['filename']!;
        // Decode the URL-encoded filename
        try {
          return Uri.decodeComponent(rawFilename);
        } catch (e) {
          debugPrint('Failed to URI decode filename from query: $e');
          try {
            // Try to decode as UTF-8
            final bytes = rawFilename.codeUnits;
            return utf8.decode(bytes, allowMalformed: true);
          } catch (e) {
            debugPrint('Failed to UTF-8 decode filename from query: $e');
            return rawFilename;
          }
        }
      }

      // Default filename
      return 'download_${DateTime.now().millisecondsSinceEpoch}';
    } catch (e) {
      debugPrint('Error extracting filename from URL: $e');
      return 'download_${DateTime.now().millisecondsSinceEpoch}';
    }
  }

  /// Start the actual download process
  Future<void> _startDownload(
    DownloadEntity download,
    BuildContext context,
  ) async {
    try {
      // Add download to the cubit first (pending status)
      if (_downloadCubit != null) {
        await _downloadCubit.addDownload(download);
      }

      final result = await _downloadService.downloadFile(
        source: download.url,
        fileName: download.fileName,
        downloadId: download.id,
        onProgress: (progress, received, total) {
          final receivedMB = (received / (1024 * 1024)).toStringAsFixed(2);
          final totalMB = (total / (1024 * 1024)).toStringAsFixed(2);
          debugPrint("Downloading: $progress% ($receivedMB MB / $totalMB MB)");
          debugPrint('Download progress: $progress%');
          // Update progress in cubit
          if (_downloadCubit != null) {
            _downloadCubit.updateProgress(download.id, progress);
          }
        },
        onFileSize: (fileSize) {
          final sizeMB = (fileSize / (1024 * 1024)).toStringAsFixed(2);
          debugPrint("File size: $sizeMB MB");
          // Update file size in cubit
          if (_downloadCubit != null) {
            _downloadCubit.updateFileSize(download.id, fileSize);
          }
        },
        onDownloadedBytes: (downloadedBytes) {
          final downloadedMB = (downloadedBytes / (1024 * 1024))
              .toStringAsFixed(2);
          debugPrint("Downloaded: $downloadedMB MB");
          // Update downloaded bytes in cubit
          if (_downloadCubit != null) {
            _downloadCubit.updateDownloadedBytes(download.id, downloadedBytes);
          }
        },
        onError: (error) {
          debugPrint('Download error: $error');
          // Update download status to failed
          if (_downloadCubit != null) {
            final failedDownload = download.copyWith(
              status: DownloadStatus.failed,
              errorMessage: error,
            );
            _downloadCubit.updateDownload(failedDownload);
          }
        },
      );

      if (result['success'] == true) {
        debugPrint('Download completed: ${result['filePath']}');

        // Update download status to completed
        if (_downloadCubit != null) {
          final completedDownload = download.copyWith(
            status: DownloadStatus.completed,
            filePath: result['filePath'],
            fileSize: result['fileSize'],
            completedAt: DateTime.now(),
            progress: 100,
          );
          await _downloadCubit.updateDownload(completedDownload);
        }
      } else if (result['paused'] == true) {
        debugPrint('Download paused: ${download.id}');
        // Update download status to paused
        if (_downloadCubit != null) {
          final pausedDownload = download.copyWith(
            status: DownloadStatus.paused,
            errorMessage: 'paused',
          );
          await _downloadCubit.updateDownload(pausedDownload);
        }
      } else {
        debugPrint('Download failed: ${result['error']}');
        // Update download status to failed
        if (_downloadCubit != null) {
          final failedDownload = download.copyWith(
            status: DownloadStatus.failed,
            errorMessage: result['error'],
          );
          await _downloadCubit.updateDownload(failedDownload);
        }
      }
    } catch (e) {
      debugPrint('Download failed: $e');
      // Update download status to failed
      if (_downloadCubit != null) {
        final failedDownload = download.copyWith(
          status: DownloadStatus.failed,
          errorMessage: e.toString(),
        );
        await _downloadCubit.updateDownload(failedDownload);
      }
    }
  }

  /// Check if URL is downloadable
  bool isDownloadableUrl(String url) {
    final downloadableExtensions = [
      '.pdf',
      '.doc',
      '.docx',
      '.xls',
      '.xlsx',
      '.ppt',
      '.pptx',
      '.zip',
      '.rar',
      '.7z',
      '.tar',
      '.gz',
      '.mp3',
      '.mp4',
      '.avi',
      '.mkv',
      '.mov',
      '.wmv',
      '.jpg',
      '.jpeg',
      '.png',
      '.gif',
      '.bmp',
      '.svg',
      '.txt',
      '.rtf',
      '.csv',
      '.json',
      '.xml',
      '.apk',
      '.ipa',
      '.exe',
      '.msi',
      '.dmg',
    ];

    final lowerUrl = url.toLowerCase();
    return downloadableExtensions.any((ext) => lowerUrl.contains(ext)) ||
        lowerUrl.contains('download') ||
        lowerUrl.contains('attachment');
  }

  /// Get file size information for a URL
  Future<String?> getFileSizeInfo(String url) async {
    try {
      final fileSize = await _downloadService.getFileSize(url);
      if (fileSize != null) {
        return _formatFileSize(fileSize);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Format file size in human readable format
  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }
}

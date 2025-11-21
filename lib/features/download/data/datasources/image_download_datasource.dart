import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/features/download/domain/entities/image_download_entity.dart';
import 'package:browser_web_project/features/download/integration/browser_download_integration.dart';
import 'package:browser_web_project/features/download/data/services/ios_download_service.dart';

abstract class ImageDownloadDataSource {
  Future<bool> downloadImage(
    ImageDownloadEntity imageDownload,
    BuildContext context,
  );
  Future<bool> downloadFile(
    String fileUrl,
    String fileName,
    BuildContext context,
  );
  Future<String> generateImageFileName(String imageUrl);
  Future<String> getExtensionFromContentType(String contentType);
  Future<bool> requestStoragePermission();
}

class ImageDownloadDataSourceImpl implements ImageDownloadDataSource {
  final Dio dio;
  final IOSDownloadService? _iosDownloadService;

  ImageDownloadDataSourceImpl({required this.dio}) 
    : _iosDownloadService = Platform.isIOS ? IOSDownloadService() : null;

  @override
  Future<bool> downloadImage(
    ImageDownloadEntity imageDownload,
    BuildContext context,
  ) async {
    try {
      if (Platform.isIOS && _iosDownloadService != null) {
        return await _downloadImageOnIOS(imageDownload, context);
      } else {
        // Android and other platforms
        return await BrowserDownloadIntegration.handleDownloadWithContext(
          context,
          imageDownload.url,
          imageDownload.fileName,
        );
      }
    } catch (e) {
      debugPrint('Failed to download image: $e');
      return false;
    }
  }

  @override
  Future<bool> downloadFile(
    String fileUrl,
    String fileName,
    BuildContext context,
  ) async {
    try {
      if (Platform.isIOS && _iosDownloadService != null) {
        return await _iosDownloadService.downloadFile(fileUrl, fileName);
      } else {
        // Android and other platforms
        return await BrowserDownloadIntegration.handleDownloadWithContext(
          context,
          fileUrl,
          fileName,
        );
      }
    } catch (e) {
      debugPrint('Failed to download file: $e');
      return false;
    }
  }

  /// iOS-specific image download implementation
  Future<bool> _downloadImageOnIOS(
    ImageDownloadEntity imageDownload,
    BuildContext context,
  ) async {
    try {
      debugPrint('🍎 iOS: Starting image download: ${imageDownload.fileName}');
      
      // Check if it's an image file
      final isImage = _isImageFile(imageDownload.fileName);
      
      if (isImage) {
        // Show iOS-specific download options
        return await _showIOSImageDownloadOptions(imageDownload, context);
      } else {
        // For non-image files, save to Documents and show share sheet
        final success = await _iosDownloadService?.saveFileToDocuments(
          imageDownload.url,
          imageDownload.fileName,
        ) ?? false;
        
        if (success && context.mounted) {
          _showSnackBar(context, '✅ File saved to Documents');
          // Optionally show share sheet
          // await _iosDownloadService!.shareFile(filePath);
        }
        
        return success;
      }
    } catch (e) {
      debugPrint('❌ iOS download error: $e');
      if (context.mounted) {
        _showSnackBar(context, '❌ Download failed: ${e.toString()}');
      }
      return false;
    }
  }

  /// Show iOS image download options (Photos or Files)
  Future<bool> _showIOSImageDownloadOptions(
    ImageDownloadEntity imageDownload,
    BuildContext context,
  ) async {
    return await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Save Image'),
          content: const Text('Where would you like to save this image?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop(true);
                await _saveToDocuments(imageDownload, context);
              },
              child: const Text('Files'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop(true);
                await _saveToPhotos(imageDownload, context);
              },
              child: const Text('Photos'),
            ),
          ],
        );
      },
    ) ?? false;
  }

  /// Save image to iOS Photos Library
  Future<void> _saveToPhotos(ImageDownloadEntity imageDownload, BuildContext context) async {
    try {
      // Check permission first
      final hasPermission = await _iosDownloadService?.checkPhotosPermission() ?? false;
      if (!hasPermission) {
        final granted = await _iosDownloadService?.requestPhotosPermission() ?? false;
        if (!granted) {
          _showSnackBar(context, '❌ Photos permission denied');
          return;
        }
      }
      
      final success = await _iosDownloadService?.saveImageToPhotos(
        imageDownload.url,
        imageDownload.fileName,
      ) ?? false;
      
      if (context.mounted) {
        if (success) {
          _showSnackBar(context, '✅ Image saved to Photos');
        } else {
          _showSnackBar(context, '❌ Failed to save to Photos');
        }
      }
    } catch (e) {
      debugPrint('❌ Error saving to Photos: $e');
      if (context.mounted) {
        _showSnackBar(context, '❌ Error: ${e.toString()}');
      }
    }
  }

  /// Save image to iOS Documents
  Future<void> _saveToDocuments(ImageDownloadEntity imageDownload, BuildContext context) async {
    try {
      final success = await _iosDownloadService?.saveFileToDocuments(
        imageDownload.url,
        imageDownload.fileName,
      ) ?? false;
      
      if (context.mounted) {
        if (success) {
          _showSnackBar(context, '✅ Image saved to Files');
        } else {
          _showSnackBar(context, '❌ Failed to save to Files');
        }
      }
    } catch (e) {
      debugPrint('❌ Error saving to Documents: $e');
      if (context.mounted) {
        _showSnackBar(context, '❌ Error: ${e.toString()}');
      }
    }
  }

  /// Check if file is an image
  bool _isImageFile(String fileName) {
    final imageExtensions = ['.jpg', '.jpeg', '.png', '.gif', '.webp', '.bmp', '.svg', '.tiff', '.ico', '.heic', '.heif', '.avif'];
    final lowerFileName = fileName.toLowerCase();
    return imageExtensions.any((ext) => lowerFileName.endsWith(ext));
  }

  /// Show snackbar message
  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Future<String> generateImageFileName(String imageUrl) async {
    try {
      final uri = Uri.parse(imageUrl);
      String baseName;
      String extension = '';

      if (uri.pathSegments.isNotEmpty) {
        final lastSegment = uri.pathSegments.last;
        if (lastSegment.contains('.')) {
          baseName = lastSegment;
          extension = lastSegment.substring(lastSegment.lastIndexOf('.'));
        } else {
          baseName = lastSegment;
        }
      } else {
        baseName = 'image_${DateTime.now().millisecondsSinceEpoch}';
      }

      if (extension.isEmpty) {
        try {
          final response = await dio
              .head(
                imageUrl,
                options: Options(
                  followRedirects: true,
                  validateStatus: (status) => status != null && status < 400,
                  headers: {
                    'User-Agent':
                        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
                  },
                ),
              )
              .timeout(const Duration(seconds: 5));

          final contentType =
              response.headers.value('content-type')?.toLowerCase();
          debugPrint("🔍 Content-Type detected: $contentType");

          if (contentType != null) {
            extension = await getExtensionFromContentType(contentType);
            debugPrint("📝 Extension from Content-Type: $extension");
          }
        } catch (e) {
          debugPrint("⚠️ Could not get Content-Type: $e");
        }
      }

      if (extension.isEmpty) {
        extension = '.jpg';
        debugPrint("🔄 Using fallback extension: $extension");
      }

      baseName = baseName.replaceAll(RegExp(r'[^\w\-_\.]'), '_');

      if (!extension.startsWith('.')) {
        extension = '.$extension';
      }

      if (baseName.endsWith(extension)) {
        return baseName;
      }

      return '$baseName$extension';
    } catch (e) {
      debugPrint("❌ Error generating filename: $e");
      return 'image_${DateTime.now().millisecondsSinceEpoch}.jpg';
    }
  }

  @override
  Future<String> getExtensionFromContentType(String contentType) async {
    final mimeType = contentType.split(';').first.trim();

    switch (mimeType) {
      case 'image/jpeg':
      case 'image/jpg':
        return '.jpg';
      case 'image/png':
        return '.png';
      case 'image/gif':
        return '.gif';
      case 'image/webp':
        return '.webp';
      case 'image/bmp':
        return '.bmp';
      case 'image/svg+xml':
        return '.svg';
      case 'image/tiff':
        return '.tiff';
      case 'image/x-icon':
      case 'image/vnd.microsoft.icon':
        return '.ico';
      case 'image/heic':
        return '.heic';
      case 'image/heif':
        return '.heif';
      case 'image/avif':
        return '.avif';
      default:
        debugPrint("⚠️ Unknown image MIME type: $mimeType");
        return '.jpg';
    }
  }

  @override
  Future<bool> requestStoragePermission() async {
    try {
      PermissionStatus status;
      if (Platform.isIOS) {
        // On iOS, we handle Photos permission separately in the iOS service
        // For Files permission, it's automatically granted for app's Documents directory
        return true;
      } else {
        status = await Permission.photos.status;
        if (status.isDenied) {
          status = await Permission.photos.request();
        }
      }
      return status.isGranted;
    } catch (e) {
      debugPrint("❌ Permission request error: $e");
      return false;
    }
  }
}

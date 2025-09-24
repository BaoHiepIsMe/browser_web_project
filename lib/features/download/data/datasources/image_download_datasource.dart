import 'dart:io';
import 'package:dio/dio.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/features/download/domain/entities/image_download_entity.dart';
import 'package:browser_web_project/features/download/integration/browser_download_integration.dart';

abstract class ImageDownloadDataSource {
  Future<bool> downloadImage(
    ImageDownloadEntity imageDownload,
    BuildContext context,
  );
  Future<String> generateImageFileName(String imageUrl);
  Future<String> getExtensionFromContentType(String contentType);
  Future<bool> requestStoragePermission();
}

class ImageDownloadDataSourceImpl implements ImageDownloadDataSource {
  final Dio dio;

  ImageDownloadDataSourceImpl({required this.dio});

  @override
  Future<bool> downloadImage(
    ImageDownloadEntity imageDownload,
    BuildContext context,
  ) async {
    try {
      return await BrowserDownloadIntegration.handleDownloadWithContext(
        context,
        imageDownload.url,
        imageDownload.fileName,
      );
    } catch (e) {
      debugPrint('Failed to download image: $e');
      return false;
    }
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
        status = await Permission.photos.status;
        if (status.isDenied) {
          status = await Permission.photos.request();
        }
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

import 'package:flutter/material.dart';
import 'package:browser_web_project/features/download/domain/entities/image_download_entity.dart';

abstract class ImageDownloadRepository {
  Future<bool> downloadImage(
    ImageDownloadEntity imageDownload, {
    required BuildContext context,
  });
  Future<String> generateImageFileName(String imageUrl);
  Future<String> getExtensionFromContentType(String contentType);
  Future<bool> requestStoragePermission();
}

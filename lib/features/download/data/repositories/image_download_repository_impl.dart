import 'package:flutter/material.dart';
import 'package:browser_web_project/features/download/domain/entities/image_download_entity.dart';
import 'package:browser_web_project/features/download/domain/repositories/image_download_repository.dart';
import 'package:browser_web_project/features/download/data/datasources/image_download_datasource.dart';

class ImageDownloadRepositoryImpl implements ImageDownloadRepository {
  final ImageDownloadDataSource dataSource;

  ImageDownloadRepositoryImpl({required this.dataSource});

  @override
  Future<bool> downloadImage(
    ImageDownloadEntity imageDownload, {
    required BuildContext context,
  }) async {
    return await dataSource.downloadImage(imageDownload, context);
  }

  @override
  Future<String> generateImageFileName(String imageUrl) async {
    return await dataSource.generateImageFileName(imageUrl);
  }

  @override
  Future<String> getExtensionFromContentType(String contentType) async {
    return await dataSource.getExtensionFromContentType(contentType);
  }

  @override
  Future<bool> requestStoragePermission() async {
    return await dataSource.requestStoragePermission();
  }
}

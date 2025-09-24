class ImageDownloadEntity {
  final String url;
  final String fileName;
  final String? mimeType;
  final String? extension;
  final DateTime? createdAt;

  const ImageDownloadEntity({
    required this.url,
    required this.fileName,
    this.mimeType,
    this.extension,
    this.createdAt,
  });
}

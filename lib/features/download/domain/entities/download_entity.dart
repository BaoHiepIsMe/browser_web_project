enum DownloadStatus {
  pending,
  downloading,
  completed,
  failed,
  cancelled,
  paused,
}

class DownloadEntity {
  final String id;
  final String fileName;
  final String url;
  final String filePath;
  final int fileSize;
  final int downloadedBytes;
  final DownloadStatus status;
  final DateTime createdAt;
  final DateTime? completedAt;
  final int? progress;
  final String? errorMessage;

  const DownloadEntity({
    required this.id,
    required this.fileName,
    required this.url,
    required this.filePath,
    required this.fileSize,
    this.downloadedBytes = 0,
    required this.status,
    required this.createdAt,
    this.completedAt,
    this.progress,
    this.errorMessage,
  });

  DownloadEntity copyWith({
    String? id,
    String? fileName,
    String? url,
    String? filePath,
    int? fileSize,
    int? downloadedBytes,
    DownloadStatus? status,
    DateTime? createdAt,
    DateTime? completedAt,
    int? progress,
    String? errorMessage,
  }) {
    return DownloadEntity(
      id: id ?? this.id,
      fileName: fileName ?? this.fileName,
      url: url ?? this.url,
      filePath: filePath ?? this.filePath,
      fileSize: fileSize ?? this.fileSize,
      downloadedBytes: downloadedBytes ?? this.downloadedBytes,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      progress: progress ?? this.progress,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  /// Convert DownloadEntity to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fileName': fileName,
      'url': url,
      'filePath': filePath,
      'fileSize': fileSize,
      'status': status.index,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'completedAt': completedAt?.millisecondsSinceEpoch,
      'progress': progress,
      'errorMessage': errorMessage,
    };
  }

  /// Create DownloadEntity from JSON
  factory DownloadEntity.fromJson(Map<String, dynamic> json) {
    return DownloadEntity(
      id: json['id'] as String,
      fileName: json['fileName'] as String,
      url: json['url'] as String,
      filePath: json['filePath'] as String,
      fileSize: json['fileSize'] as int,
      status: DownloadStatus.values[json['status'] as int],
      createdAt: DateTime.fromMillisecondsSinceEpoch(json['createdAt'] as int),
      completedAt:
          json['completedAt'] != null
              ? DateTime.fromMillisecondsSinceEpoch(json['completedAt'] as int)
              : null,
      progress: json['progress'] as int?,
      errorMessage: json['errorMessage'] as String?,
    );
  }
}

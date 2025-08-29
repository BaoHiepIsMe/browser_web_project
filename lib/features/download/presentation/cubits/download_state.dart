import 'package:browser_web_project/features/download/domain/entities/download_entity.dart';

abstract class DownloadState {
  const DownloadState();
}

class DownloadInitial extends DownloadState {}

class DownloadLoading extends DownloadState {}

class DownloadLoaded extends DownloadState {
  final List<DownloadEntity> downloads;
  
  const DownloadLoaded(this.downloads);
}

class DownloadError extends DownloadState {
  final String message;
  
  const DownloadError(this.message);
}

// class DownloadProgress extends DownloadState {
//   final String downloadId;
//   final int progress;
  
//   const DownloadProgress(this.downloadId, this.progress);
// }

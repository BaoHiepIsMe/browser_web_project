import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/features/download/domain/entities/download_entity.dart';
import 'package:browser_web_project/features/download/domain/repositories/download_repository.dart';
import 'package:browser_web_project/features/download/domain/usecases/add_download_usecase.dart';
import 'package:browser_web_project/features/download/domain/usecases/get_downloads_usecase.dart';
import 'package:browser_web_project/features/download/domain/usecases/update_download_usecase.dart';
import 'package:browser_web_project/features/download/domain/usecases/remove_download_usecase.dart';
import 'package:browser_web_project/features/download/domain/usecases/clear_downloads_usecase.dart';
import 'package:browser_web_project/features/download/domain/usecases/pause_download_usecase.dart';
import 'package:browser_web_project/features/download/domain/usecases/resume_download_usecase.dart';
import 'package:browser_web_project/features/download/domain/usecases/cancel_download_usecase.dart';
import 'package:browser_web_project/features/download/presentation/cubits/download_state.dart';

class DownloadCubit extends Cubit<DownloadState> {
  final GetDownloadsUseCase getDownloadsUseCase;
  final AddDownloadUseCase addDownloadUseCase;
  final UpdateDownloadUseCase updateDownloadUseCase;
  final RemoveDownloadUseCase removeDownloadUseCase;
  final ClearDownloadsUseCase clearDownloadsUseCase;
  final PauseDownloadUseCase pauseDownloadUseCase;
  final ResumeDownloadUseCase resumeDownloadUseCase;
  final CancelDownloadUseCase cancelDownloadUseCase;

  DownloadCubit({
    required this.getDownloadsUseCase,
    required this.addDownloadUseCase,
    required this.updateDownloadUseCase,
    required this.removeDownloadUseCase,
    required this.clearDownloadsUseCase,
    required this.pauseDownloadUseCase,
    required this.resumeDownloadUseCase,
    required this.cancelDownloadUseCase,
  }) : super(DownloadInitial());

  Future<void> getDownloads() async {
    emit(DownloadLoading());
    try {
      final downloads = await getDownloadsUseCase();
      emit(DownloadLoaded(downloads));
    } catch (e) {
      emit(DownloadError(e.toString()));
    }
  }

  Future<void> addDownload(DownloadEntity download) async {
    try {
      await addDownloadUseCase(download);
      await getDownloads();
    } catch (e) {
      emit(DownloadError(e.toString()));
    }
  }

  Future<void> updateDownload(DownloadEntity download) async {
    try {
      await updateDownloadUseCase(download);
      
      // If download is completed, ensure it's properly added to the list
      if (download.status == DownloadStatus.completed) {
        await _handleCompletedDownload(download);
      }
      
      await getDownloads();
    } catch (e) {
      emit(DownloadError(e.toString()));
    }
  }

  Future<void> removeDownload(String id) async {
    try {
      await removeDownloadUseCase(id);
      await getDownloads();
    } catch (e) {
      emit(DownloadError(e.toString()));
    }
  }

  Future<void> clearDownloads() async {
    try {
      await clearDownloadsUseCase();
      await getDownloads();
    } catch (e) {
      emit(DownloadError(e.toString()));
    }
  }

  Future<void> pauseDownload(String id) async {
    try {
      await pauseDownloadUseCase(id);
      await getDownloads();
    } catch (e) {
      emit(DownloadError(e.toString()));
    }
  }

  Future<void> resumeDownload(String id) async {
    try {
      await resumeDownloadUseCase(id);
      await getDownloads();
    } catch (e) {
      emit(DownloadError(e.toString()));
    }
  }

  Future<void> cancelDownload(String id) async {
    try {
      await cancelDownloadUseCase(id);
      await getDownloads();
    } catch (e) {
      emit(DownloadError(e.toString()));
    }
  }

  void updateProgress(String downloadId, int progress) {
    emit(DownloadProgress(downloadId, progress));
  }

  
  Future<void> _handleCompletedDownload(DownloadEntity download) async {
    try {
      
      final completedDownload = download.copyWith(
        status: DownloadStatus.completed,
        completedAt: download.completedAt ?? DateTime.now(),
        progress: 100,
      );
      
      // Update the download in storage
      await updateDownloadUseCase(completedDownload);
      
      // Refresh the downloads list to show the completed download
      await getDownloads();
      
      print('Download completed and added to list: ${download.fileName}');
    } catch (e) {
      print('Error handling completed download: $e');
    }
  }

  
  Future<void> addCompletedDownload(String fileName, String url, String filePath, int fileSize) async {
    try {
      final download = DownloadEntity(
        id: 'download_${DateTime.now().millisecondsSinceEpoch}',
        fileName: fileName,
        url: url,
        filePath: filePath,
        fileSize: fileSize,
        status: DownloadStatus.completed,
        createdAt: DateTime.now(),
        completedAt: DateTime.now(),
        progress: 100,
      );
      
      await addDownloadUseCase(download);
      await getDownloads();
      
      print('Completed download added to list: $fileName');
    } catch (e) {
      print('Error adding completed download: $e');
      emit(DownloadError(e.toString()));
    }
  }

  
}

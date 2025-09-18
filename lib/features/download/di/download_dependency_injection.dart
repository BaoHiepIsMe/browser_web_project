import 'package:shared_preferences/shared_preferences.dart';
import 'package:browser_web_project/features/download/data/services/download_service.dart';
import 'package:browser_web_project/features/download/data/services/download_manager.dart';
import 'package:browser_web_project/features/download/data/services/webview_interceptor.dart';
import 'package:browser_web_project/features/download/data/repositories/download_repository_impl.dart';
import 'package:browser_web_project/features/download/domain/repositories/download_repository.dart';
import 'package:browser_web_project/features/download/presentation/cubits/download_cubit.dart';

class DownloadDependencyInjection {
  static Future<void> initialize() async {
    // Initialize shared preferences
    final prefs = await SharedPreferences.getInstance();
    
    // Create services
    final downloadService = DownloadService();
    final downloadManager = DownloadManager(downloadService);
    final webViewInterceptor = WebViewDownloadInterceptor(downloadManager);
    
    // Create repository
    final downloadRepository = DownloadRepositoryImpl(downloadService, prefs);
    
    // Store instances for later use
    _instances = {
      'downloadService': downloadService,
      'downloadManager': downloadManager,
      'webViewInterceptor': webViewInterceptor,
      'downloadRepository': downloadRepository,
    };
  }

  static Map<String, dynamic> _instances = {};

  static T get<T>(String key) {
    if (_instances.containsKey(key)) {
      return _instances[key] as T;
    }
    throw Exception('Instance not found for key: $key');
  }

  /// Update the DownloadManager with the DownloadCubit reference
  static void updateDownloadManagerWithCubit(DownloadCubit downloadCubit) {
    // Create a new DownloadManager instance with the cubit
    final updatedDownloadManager = DownloadManager(
      downloadService,
      downloadCubit: downloadCubit,
    );
    // Update the instance
    _instances['downloadManager'] = updatedDownloadManager;
  }

  static DownloadService get downloadService => get<DownloadService>('downloadService');
  static DownloadManager get downloadManager => get<DownloadManager>('downloadManager');
  static WebViewDownloadInterceptor get webViewInterceptor => get<WebViewDownloadInterceptor>('webViewInterceptor');
  static DownloadRepository get downloadRepository => get<DownloadRepository>('downloadRepository');
}

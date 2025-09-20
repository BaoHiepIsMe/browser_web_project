import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'package:browser_web_project/features/download/data/services/download_service.dart';
import 'package:browser_web_project/features/download/data/services/download_manager.dart';
import 'package:browser_web_project/features/download/data/services/webview_interceptor.dart';
import 'package:browser_web_project/features/download/data/repositories/download_repository_impl.dart';
import 'package:browser_web_project/features/download/domain/repositories/download_repository.dart';
import 'package:browser_web_project/features/download/presentation/cubits/download_cubit.dart';

// Image download imports
import 'package:browser_web_project/features/download/data/services/image_download_service.dart';
import 'package:browser_web_project/features/download/data/datasources/image_download_datasource.dart';
import 'package:browser_web_project/features/download/data/repositories/image_download_repository_impl.dart';
import 'package:browser_web_project/features/download/domain/repositories/image_download_repository.dart';
import 'package:browser_web_project/features/download/domain/usecases/download_image_usecase.dart';
import 'package:browser_web_project/features/download/domain/usecases/generate_image_filename_usecase.dart';
import 'package:browser_web_project/features/download/domain/usecases/request_storage_permission_usecase.dart';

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
    
    // Create image download dependencies
    final dio = Dio();
    final imageDownloadDataSource = ImageDownloadDataSourceImpl(dio: dio);
    final imageDownloadRepository = ImageDownloadRepositoryImpl(dataSource: imageDownloadDataSource);
    
    // Create image download use cases
    final downloadImageUseCase = DownloadImageUseCase(imageDownloadRepository);
    final generateImageFileNameUseCase = GenerateImageFileNameUseCase(imageDownloadRepository);
    final requestStoragePermissionUseCase = RequestStoragePermissionUseCase(imageDownloadRepository);
    
    // Create image download service
    final imageDownloadService = ImageDownloadService(
      downloadImageUseCase: downloadImageUseCase,
      generateImageFileNameUseCase: generateImageFileNameUseCase,
      requestStoragePermissionUseCase: requestStoragePermissionUseCase,
    );
    
    // Store instances for later use
    _instances = {
      'downloadService': downloadService,
      'downloadManager': downloadManager,
      'webViewInterceptor': webViewInterceptor,
      'downloadRepository': downloadRepository,
      'imageDownloadService': imageDownloadService,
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
  static ImageDownloadService get imageDownloadService => get<ImageDownloadService>('imageDownloadService');
}

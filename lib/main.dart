import 'dart:io' show Platform;

// Flutter imports
import 'package:browser_web_project/features/settings/presentation/widget/delete_all/data/repositories/delete_repository_impl.dart';
import 'package:browser_web_project/features/settings/presentation/widget/delete_all/domain/usecases/delete_all_data_usecase.dart';
import 'package:browser_web_project/features/settings/presentation/widget/delete_all/presentation/cubits/delete_all_cubit.dart';
import 'package:browser_web_project/features/settings/presentation/widget/delete_all/presentation/screen/delete_all_data.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/data/datasources/search_engine_local_data_source.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/data/repositories/search_engine_repository_impl.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/domain/usecases/get_current_engine.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/domain/usecases/get_search_engines.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/domain/usecases/save_search_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Core theme imports
import 'core/core.dart';
import 'core/services/auto_theme_service.dart';
import 'core/utils/debug_helper.dart';
import 'core/providers/theme_provider.dart';
import 'core/providers/language_provider.dart';
import 'core/l10n/app_localizations.dart';
import 'core/responsive/responsive.dart';

// App barrel import
import 'features/bookmark/bookmark.dart';
import 'features/browser/browser.dart';
import 'features/container_tab/container_tab.dart';
import 'features/download/download.dart';
import 'features/history/history.dart';
import 'features/homepage/homepage.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/presentation/cubits/search_engine_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // DEBUG: Log platform info at app startup
  debugPrint('🚀 ==================== APP STARTUP ====================');
  debugPrint('🔍 [Main] Platform.isAndroid: ${Platform.isAndroid}');
  debugPrint('🔍 [Main] Platform.isIOS: ${Platform.isIOS}');
  debugPrint('🔍 [Main] Platform.operatingSystem: ${Platform.operatingSystem}');
  debugPrint('🔍 [Main] Platform.operatingSystemVersion: ${Platform.operatingSystemVersion}');
  debugPrint('🚀 ======================================================');

  // Initialize auto theme service first
  final autoThemeService = AutoThemeService();
  await autoThemeService.initialize();
  
  // Initialize app theme provider
  final appThemeProvider = AppThemeProvider();
  
  // Initialize language provider
  final languageProvider = LanguageProvider();
  
  // Set up debug helper
  DebugHelper.setAutoThemeService(autoThemeService);

  // Initialize download system
  try {
    await DownloadDependencyInjection.initialize();
  } catch (e) {
    debugPrint('Failed to initialize download system: $e');
  }

  // Bookmark
  final localDataSource = BookmarkLocalDataSourceImpl();
  final bookmarkRepository = BookmarkRepositoryImpl(localDataSource);
  final addBookmark = AddBookmarkUseCase(bookmarkRepository);
  final removeBookmark = RemoveBookmarkUseCase(bookmarkRepository);
  final getBookmarks = GetBookmarksUseCase(bookmarkRepository);
  final clearAll = ClearBookmarksUseCase(bookmarkRepository);

  // Browser
  final browserLocalDataSource = BrowserLocalDataSourceImpl();
  final browserRepository = BrowserRepositoryImpl(browserLocalDataSource);
  final getBrowserInfo = GetBrowserInfoUseCase(browserRepository);
  final setZoomLevel = SetZoomLevelUseCase(browserRepository);
  final updateBrowserState = UpdateBrowserStateUseCase(browserRepository);
  final navigateToUrl = NavigateToUrlUseCase(browserRepository);

  // History
  final historyLocalDataSource = HistoryLocalDataSourceImpl();
  final historyRepository = HistoryRepositoryImpl(historyLocalDataSource);
  final addHistory = AddHistoryUseCase(historyRepository);
  final getHistory = GetHistoryUseCase(historyRepository);
  final removeHistory = RemoveHistoryUseCase(historyRepository);
  final clearHistory = ClearHistoryUseCase(historyRepository);
  final isHistoryEnabled = IsHistoryEnabledUseCase(historyRepository);
  final setHistoryEnabled = SetHistoryEnabledUseCase(historyRepository);

  // Download
  final downloadRepository = DownloadDependencyInjection.downloadRepository;
  final getDownloads = GetDownloadsUseCase(downloadRepository);
  final addDownload = AddDownloadUseCase(downloadRepository);
  final updateDownload = UpdateDownloadUseCase(downloadRepository);
  final removeDownload = RemoveDownloadUseCase(downloadRepository);
  final clearDownloads = ClearDownloadsUseCase(downloadRepository);
  final pauseDownload = PauseDownloadUseCase(downloadRepository);
  final resumeDownload = ResumeDownloadUseCase(downloadRepository);
  final cancelDownload = CancelDownloadUseCase(downloadRepository);

  // Set Home Page
  final homepageLocalDataSource = HomepageDataSourceImpl();
  final homepageRepository = SetHomepageRepositoryImpl(homepageLocalDataSource);
  final setHomepage = SetHomepageUsecase(homepageRepository);
  final deleteHomepage = DeleteHomepageUsecase(homepageRepository);
  final getHomepage = GetHomepageUsecase(homepageRepository);

  //Tabs
  final tabLocalDataSource = TabLocalDatasource();
  final tabRepository = TabRepositoryImpl(tabLocalDataSource);
  final addTab = AddTab(tabRepository);
  final closeTab = CloseTab(tabRepository);
  final closeAllTab = CloseAllTabs(tabRepository);
  final getTabs = GetTabs(tabRepository);
  final toggleLock = ToggleLock(tabRepository);
  final updateTabCurrent = UpdateTabCurrentUsecase(tabRepository);
  final setPinnedMode = SetPinnedMode(tabRepository);
  final getPinnedMode = GetPinnedModeUsecase(tabRepository);
  final setCurrentTab = SetCurrentTab(tabRepository);
  final getCurrentTab = GetCurrentTabId(tabRepository);

  //delete all data
  final deleteAllDataRepository = DeleteRepositoryImpl();
  final useCaseDelete = DeleteAllDataUseCase(deleteAllDataRepository);
  
  //engine search
  final engineSearchDataSource = SearchEngineLocalDataSourceImpl();
  final engineSearchRepository = SearchEngineRepositoryImpl(engineSearchDataSource);
  final getEngines = GetSearchEngines(engineSearchRepository);
  final getCurrent = GetCurrentEngine(engineSearchRepository);
  final saveEngine = SaveSearchEngine(engineSearchRepository);
  
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<BookmarkCubit>(
          create:
              (_) => BookmarkCubit(
                addBookmark: addBookmark,
                removeBookmark: removeBookmark,
                getBookmarks: getBookmarks,
                clearAll: clearAll,
              )..loadBookmarks(),
        ),
        BlocProvider<BrowserCubit>(
          create:
              (_) => BrowserCubit(
                getBrowserInfo: getBrowserInfo,
                setZoomLevel: setZoomLevel,
                updateBrowserState: updateBrowserState,
                navigateToUrl: navigateToUrl,
              )..loadBrowserInfo(),
        ),
        BlocProvider<HistoryCubit>(
          create:
              (_) => HistoryCubit(
                addHistory: addHistory,
                removeHistory: removeHistory,
                getHistory: getHistory,
                clearHistory: clearHistory,
                isHistoryEnabled: isHistoryEnabled,
                setHistoryEnabled: setHistoryEnabled,
              )..loadHistory(),
        ),
        BlocProvider<DownloadCubit>(
          create: (_) {
            final downloadCubit = DownloadCubit(
              getDownloadsUseCase: getDownloads,
              addDownloadUseCase: addDownload,
              updateDownloadUseCase: updateDownload,
              removeDownloadUseCase: removeDownload,
              clearDownloadsUseCase: clearDownloads,
              pauseDownloadUseCase: pauseDownload,
              resumeDownloadUseCase: resumeDownload,
              cancelDownloadUseCase: cancelDownload,
            );

            // Connect the DownloadCubit to the DownloadManager
            DownloadDependencyInjection.updateDownloadManagerWithCubit(
              downloadCubit,
            );

            // Load downloads
            downloadCubit.getDownloads();

            return downloadCubit;
          },
        ),

        BlocProvider<HomepageCubit>(
          create:
              (_) => HomepageCubit(
                setHomepage: setHomepage,
                deleteHomepage: deleteHomepage,
                getHomepage: getHomepage,
              )..loadHomepage(),
        ),
        BlocProvider<TabCubit>(
          create:
              (_) => TabCubit(
                addTabUsecase: addTab,
                closeTabUsecase: closeTab,
                closeAllTabsUsecase: closeAllTab,
                getTabsUsecase: getTabs,
                toggleLockUsecase: toggleLock,
                updateTabCurrentUsecase: updateTabCurrent,
                getCurrentTabIdUsecase: getCurrentTab,
                getPinnedModeUsecase: getPinnedMode,
                setCurrentTabUsecase: setCurrentTab,
                setPinnedModeUsecase: setPinnedMode, 

                
                
              )..loadTabs(),
        ),
        BlocProvider(
          create: (_) => DeleteAllCubit(useCaseDelete),
          child: const DeleteAllPage(),
        ),

        BlocProvider<SearchEngineCubit>(
        create: (_) {
          final cubit = SearchEngineCubit(
            getEngines: getEngines,
            getCurrent: getCurrent,
            saveEngine: saveEngine,
          );

          cubit.load();
          return cubit;
        },
      )
      ],
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider<AutoThemeService>.value(
            value: autoThemeService,
          ),
          ChangeNotifierProvider<AppThemeProvider>.value(
            value: appThemeProvider,
          ),
          ChangeNotifierProvider<LanguageProvider>.value(
            value: languageProvider,
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer3<AutoThemeService, AppThemeProvider, LanguageProvider>(
      builder: (context, autoThemeService, appThemeProvider, languageProvider, child) {
        return ScreenUtilInit(
          designSize: ResponsiveConstants.defaultDesignSize,
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            SizeConfig.init(context);
            
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: "Web Browser",
              theme: appThemeProvider.getThemeData(Brightness.light),
              darkTheme: appThemeProvider.getThemeData(Brightness.dark),
              themeMode: autoThemeService.currentThemeMode,
              locale: languageProvider.currentLocale,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: const [
                Locale('en'), // English
                Locale('vi'), // Vietnamese
                Locale('zh'), // Chinese (Simplified)
                Locale('es'), // Spanish
                Locale('fr'), // French
                Locale('de'), // German
                Locale('ja'), // Japanese
                Locale('ko'), // Korean
                Locale('ru'), // Russian
                Locale('pt'), // Portuguese
              ],
              routes: {
                '/bookmarks': (context) => const BookmarksScreen(),
                '/history': (context) => const HistoryScreen(),
                '/tab': (context) => const TabContainer(),
                '/downloads': (context) => const DownloadScreen(),
              },
              home: BlocBuilder<HomepageCubit, HomepageState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const Scaffold(
                      body: Center(child: CircularProgressIndicator()),
                    ),
                    loading: () => const Scaffold(
                      body: Center(child: CircularProgressIndicator()),
                    ),
                    loaded: (url) => HomeScreen(url: url),
                    error: (message) => Scaffold(
                      body: Center(child: Text("Error: $message")),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}

// Flutter imports
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

// Core theme imports
import 'core/core.dart';
import 'core/services/auto_theme_service.dart';
import 'core/utils/debug_helper.dart';
import 'core/providers/theme_provider.dart';
import 'core/providers/language_provider.dart';
import 'core/l10n/app_localizations.dart';

// App barrel import
import 'features/bookmark/bookmark.dart';
import 'features/browser/browser.dart';
import 'features/container_tab/container_tab.dart';
import 'features/download/download.dart';
import 'features/history/history.dart';
import 'features/homepage/homepage.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/cubits/search_engine_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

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
              )..loadTabs(),
        ),
        BlocProvider<SearchEngineCubit>(
          create: (_) => SearchEngineCubit()..loadSearchEngines(),
        ),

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
  }
}

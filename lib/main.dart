import 'package:browser_web_project/features/container_tab/data/datasource/tab_datasource_impl.dart';
import 'package:browser_web_project/features/container_tab/data/repositories/tab_repository_impl.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/add_tab_usecase.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/close_all_tab_usecase.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/close_tab_usecase.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/get_tab_usecase.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/toggle_lock.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/update_tab_current_usecase.dart';
import 'package:browser_web_project/features/container_tab/presentation/cubits/tab_cubit.dart';
import 'package:browser_web_project/features/container_tab/presentation/screens/tab.dart';
import 'package:browser_web_project/features/homepage/data/datasource/homepage_data_source_impl.dart';
import 'package:browser_web_project/features/homepage/data/repositories/set_homepage_repository_impl.dart';
import 'package:browser_web_project/features/homepage/domain/usecase/delete_homepage_usecase.dart';
import 'package:browser_web_project/features/homepage/domain/usecase/get_homepage_usecase.dart';
import 'package:browser_web_project/features/homepage/domain/usecase/set_homepage_usecase.dart';
import 'package:browser_web_project/features/homepage/presentation/cubits/homepage_cubit.dart';
import 'package:browser_web_project/features/homepage/presentation/cubits/homepage_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:browser_web_project/features/bookmark/presentation/cubits/bookmark_cubit.dart';
import 'package:browser_web_project/features/browser/presentation/cubits/browser_cubit.dart';
import 'package:browser_web_project/features/history/presentation/cubits/history_cubit.dart';
import 'package:browser_web_project/features/browser/presentation/screens/home_screen.dart';
import 'package:browser_web_project/features/bookmark/presentation/screens/bookmarks_screen.dart';
import 'package:browser_web_project/features/history/presentation/screens/history_screen.dart';

import 'package:browser_web_project/features/bookmark/data/datasource/bookmark_local_data_source.dart';
import 'package:browser_web_project/features/bookmark/data/repositories/bookmark_repository_impl.dart';
import 'package:browser_web_project/features/bookmark/domain/usecases/add_bookmark_usecase.dart';
import 'package:browser_web_project/features/bookmark/domain/usecases/remove_bookmark_usecase.dart';
import 'package:browser_web_project/features/bookmark/domain/usecases/get_bookmarks_usecase.dart';
import 'package:browser_web_project/features/bookmark/domain/usecases/clear_bookmarks_usecase.dart';

import 'package:browser_web_project/features/browser/data/datasource/browser_local_data_source_impl.dart';
import 'package:browser_web_project/features/browser/data/repositories/browser_repository_impl.dart';
import 'package:browser_web_project/features/browser/domain/usecases/get_browser_info_usecase.dart';
import 'package:browser_web_project/features/browser/domain/usecases/set_zoom_level_usecase.dart';
import 'package:browser_web_project/features/browser/domain/usecases/update_browser_state_usecase.dart';
import 'package:browser_web_project/features/browser/domain/usecases/navigate_to_url_usecase.dart';

import 'package:browser_web_project/features/history/data/datasource/history_local_data_source_impl.dart';
import 'package:browser_web_project/features/history/data/repositories/history_repository_impl.dart';
import 'package:browser_web_project/features/history/domain/usecases/add_history_usecase.dart';
import 'package:browser_web_project/features/history/domain/usecases/get_history_usecase.dart';
import 'package:browser_web_project/features/history/domain/usecases/remove_history_usecase.dart';
import 'package:browser_web_project/features/history/domain/usecases/clear_history_usecase.dart';
import 'package:browser_web_project/features/history/domain/usecases/is_history_enabled_usecase.dart';
import 'package:browser_web_project/features/history/domain/usecases/set_history_enabled_usecase.dart';

void main() {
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
          create: (_) => BookmarkCubit(
            addBookmark: addBookmark,
            removeBookmark: removeBookmark,
            getBookmarks: getBookmarks,
            clearAll: clearAll,
          )..loadBookmarks(),
        ),
        BlocProvider<BrowserCubit>(
          create: (_) => BrowserCubit(
            getBrowserInfo: getBrowserInfo,
            setZoomLevel: setZoomLevel,
            updateBrowserState: updateBrowserState,
            navigateToUrl: navigateToUrl,
          )..loadBrowserInfo(),
        ),
        BlocProvider<HistoryCubit>(
          create: (_) => HistoryCubit(
            addHistory: addHistory,
            removeHistory: removeHistory,
            getHistory: getHistory,
            clearHistory: clearHistory,
            isHistoryEnabled: isHistoryEnabled,
            setHistoryEnabled: setHistoryEnabled,
          )..loadHistory(),
        ),
        BlocProvider<HomepageCubit>(
          create: (_) => HomepageCubit(
            setHomepage: setHomepage, 
            deleteHomepage: deleteHomepage, 
            getHomepage: getHomepage)..loadHomepage()
          ),
          BlocProvider<TabCubit>(
            create: (_) => TabCubit(
              addTabUsecase:addTab,
              closeTabUsecase:closeTab,
              closeAllTabsUsecase:closeAllTab,
              getTabsUsecase: getTabs,
              toggleLockUsecase: toggleLock,
              updateTabCurrentUsecase: updateTabCurrent,
            )..loadTabs(),
          ),
      ],
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Web Browser",
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.light,
      ),
      routes: {
        '/bookmarks': (context) => const BookmarksScreen(),
        '/history': (context) => const HistoryScreen(),
        '/tab':(context) => const TabContainer(),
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
  }
}

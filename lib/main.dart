import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/features/bookmark/presentation/cubits/bookmark_cubit.dart';
import 'package:browser_web_project/features/browser/presentation/screens/home_screen.dart';
import 'package:browser_web_project/features/bookmark/presentation/screens/bookmarks_screen.dart';
import 'package:browser_web_project/features/bookmark/data/datasource/bookmark_local_data_source.dart';
import 'package:browser_web_project/features/bookmark/data/repositories/bookmark_repository_impl.dart';
import 'package:browser_web_project/features/bookmark/domain/usecases/add_bookmark_usecase.dart';
import 'package:browser_web_project/features/bookmark/domain/usecases/remove_bookmark_usecase.dart';
import 'package:browser_web_project/features/bookmark/domain/usecases/get_bookmarks_usecase.dart';
import 'package:browser_web_project/features/bookmark/domain/usecases/clear_bookmarks_usecase.dart';

void main() {
  final localDataSource = BookmarkLocalDataSourceImpl();

  // Repository
  final bookmarkRepository = BookmarkRepositoryImpl(localDataSource);

  // UseCases
  final addBookmark = AddBookmarkUseCase(bookmarkRepository);
  final removeBookmark = RemoveBookmarkUseCase(bookmarkRepository);
  final getBookmarks = GetBookmarksUseCase(bookmarkRepository);
  final clearAll = ClearBookmarksUseCase(bookmarkRepository);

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
      },
      home: const HomeScreen(url: 'https://www.google.com'),
    );
  }
}

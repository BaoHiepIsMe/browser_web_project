import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/bookmark_entity.dart';
import '../../domain/usecases/add_bookmark_usecase.dart';
import '../../domain/usecases/get_bookmarks_usecase.dart';
import '../../domain/usecases/remove_bookmark_usecase.dart';
import '../../domain/usecases/clear_bookmarks_usecase.dart';

part 'bookmark_state.dart';             
part 'bookmark_cubit.freezed.dart'; 

class BookmarkCubit extends Cubit<BookmarkState> {
  final AddBookmarkUseCase addBookmark;
  final RemoveBookmarkUseCase removeBookmark;
  final GetBookmarksUseCase getBookmarks;
  final ClearBookmarksUseCase clearAll;

  BookmarkCubit({
    required this.addBookmark,
    required this.removeBookmark,
    required this.getBookmarks,
    required this.clearAll,
  }) : super(const BookmarkState.initial());

  Future<void> loadBookmarks() async {
    emit(const BookmarkState.loading());
    try {
      final bookmarks = await getBookmarks();
      emit(BookmarkState.loaded(bookmarks));
    } catch (e) {
      emit(BookmarkState.error(e.toString()));
    }
  }

  Future<void> add(BookmarkEntity bookmark) async {
    await addBookmark(bookmark);
    await loadBookmarks();
  }

  Future<void> remove(String url) async {
    await removeBookmark(url);
    await loadBookmarks();
  }

  Future<void> clearAllBookmarks() async {
    await clearAll();
    await loadBookmarks();
  }
}

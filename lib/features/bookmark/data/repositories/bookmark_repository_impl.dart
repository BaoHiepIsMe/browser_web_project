// lib/features/bookmark/data/repositories/bookmark_repository_impl.dart
import '../../domain/entities/bookmark_entity.dart';
import '../../domain/repositories/bookmark_repository.dart';
import '../datasource/bookmark_local_data_source.dart';
import '../model/bookmark_model.dart';

class BookmarkRepositoryImpl implements BookmarkRepository {
  final BookmarkLocalDataSource localDataSource;

  BookmarkRepositoryImpl(this.localDataSource);

  @override
  Future<List<BookmarkEntity>> getBookmarks() {
    return localDataSource.getBookmarks();
  }

  @override
  Future<void> addBookmark(BookmarkEntity bookmark) {
    final model = BookmarkModel(title: bookmark.title, url: bookmark.url);
    return localDataSource.saveBookmark(model);
  }

  @override
  Future<void> removeBookmark(String url) {
    return localDataSource.removeBookmark(url);
  }

  @override
  Future<void> clearAll() {
    return localDataSource.clearBookmarks(); 
  }
}

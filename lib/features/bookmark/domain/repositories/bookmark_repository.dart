import 'package:browser_web_project/features/bookmark/domain/entities/bookmark_entity.dart';

abstract class BookmarkRepository {
  Future<void> addBookmark(BookmarkEntity bookmark);
  Future<void> removeBookmark(String url);
  Future<List<BookmarkEntity>> getBookmarks();
  Future<void> clearAll();
}

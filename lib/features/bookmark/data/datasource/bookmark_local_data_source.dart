// lib/features/bookmark/data/datasources/bookmark_local_data_source.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:browser_web_project/features/bookmark/data/model/bookmark_model.dart';

abstract class BookmarkLocalDataSource {
  Future<List<BookmarkModel>> getBookmarks();
  Future<void> saveBookmark(BookmarkModel bookmark);
  Future<void> removeBookmark(String url);
  Future<void> clearBookmarks();
}

class BookmarkLocalDataSourceImpl implements BookmarkLocalDataSource {
  static const _bookmarkKey = 'bookmarks';

  @override
  Future<List<BookmarkModel>> getBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStringList = prefs.getStringList(_bookmarkKey) ?? [];
    return jsonStringList
        .map((jsonStr) => BookmarkModel.fromJson(json.decode(jsonStr)))
        .toList();
  }

  @override
  Future<void> saveBookmark(BookmarkModel bookmark) async {
    final prefs = await SharedPreferences.getInstance();
    final bookmarks = await getBookmarks();
    final updated = [...bookmarks, bookmark];
    final encoded = updated.map((e) => json.encode(e.toJson())).toList();
    await prefs.setStringList(_bookmarkKey, encoded);
  }

  @override
  Future<void> removeBookmark(String url) async {
    final prefs = await SharedPreferences.getInstance();
    final bookmarks = await getBookmarks();
    final updated = bookmarks.where((b) => b.url != url).toList();
    final encoded = updated.map((e) => json.encode(e.toJson())).toList();
    await prefs.setStringList(_bookmarkKey, encoded);
  }

  @override
  Future<void> clearBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_bookmarkKey);
  }
}

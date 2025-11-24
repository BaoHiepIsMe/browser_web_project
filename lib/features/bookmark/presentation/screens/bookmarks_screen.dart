import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/features/bookmark/bookmark.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import '../widgets/widgets.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  bool isEditMode = false;

  void _toggleEditMode() {
    setState(() {
      isEditMode = !isEditMode;
    });
  }

  void _reorderBookmarks(List<BookmarkEntity> bookmarks, int oldIndex, int newIndex) {
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }
    
    final bookmarksList = List<BookmarkEntity>.from(bookmarks);
    final BookmarkEntity item = bookmarksList.removeAt(oldIndex);
    bookmarksList.insert(newIndex, item);
    
    // Update the bookmark order in cubit
    context.read<BookmarkCubit>().reorderBookmarks(bookmarksList);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, String>?;

    final title = args?['title'] ?? context.l10n.noTitle;
    final url = args?['url'] ?? context.l10n.noUrl;

    return Scaffold(
      backgroundColor: BrowserColors.getScaffoldBackground(isDarkMode),
      body: SafeArea(
        child: Column(
          children: [
            BookmarkAppBar(
              isEditMode: isEditMode,
              onToggleEditMode: _toggleEditMode,
            ),
            Expanded(
              child: BlocBuilder<BookmarkCubit, BookmarkState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    loaded: (bookmarks) {
                      return BookmarkListWidget(
                        bookmarks: bookmarks,
                        isEditMode: isEditMode,
                        title: title,
                        url: url,
                        onReorder: _reorderBookmarks,
                      );
                    },
                    orElse:
                        () => const Center(child: CircularProgressIndicator()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
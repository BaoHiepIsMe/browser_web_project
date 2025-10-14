import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/features/bookmark/bookmark.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:provider/provider.dart';
import 'bookmark_item_widget.dart';
import 'edit_bookmark_dialog.dart';
import 'bookmark_action_button.dart';

class BookmarkListWidget extends StatelessWidget {

  final List<BookmarkEntity> bookmarks;
  final bool isEditMode;
  final String title;
  final String url;
  final Function(List<BookmarkEntity>, int, int) onReorder;

  const BookmarkListWidget({
    super.key,
    required this.bookmarks,
    required this.isEditMode,
    required this.title,
    required this.url,
    required this.onReorder,
  });

  @override
  Widget build(BuildContext context) {
    if (isEditMode) {
      return _buildEditModeList(context);
    } else {
      return _buildNormalModeList(context);
    }
  }

  Widget _buildEditModeList(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Container(
      color: BrowserColors.getScaffoldBackground(isDarkMode),
      child: Column(
        children: [
          ReorderableListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            onReorder: (oldIndex, newIndex) {
              onReorder(bookmarks, oldIndex, newIndex);
            },
            children: bookmarks.asMap().entries.map((entry) {
              final bookmark = entry.value;
              return ReorderableDragStartListener(
                index: entry.key,
                key: ValueKey(bookmark.url),
                child: BookmarkItemWidget(
                  bookmark: bookmark,
                  isEditMode: isEditMode,
                  onEdit: () => EditBookmarkDialog.show(context, bookmark),
                ),
              );
            }).toList(),
          ),
          // Action buttons below reorderable list  
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                color: BrowserColors.getScaffoldBackground(isDarkMode),
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    ..._buildActionButtons(context),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNormalModeList(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Container(
      color: BrowserColors.getScaffoldBackground(isDarkMode),
      child: ListView(
        children: [
          ...bookmarks.map(
            (bookmark) => BookmarkItemWidget(
              bookmark: bookmark,
              isEditMode: isEditMode,
              onEdit: () => EditBookmarkDialog.show(context, bookmark),
            ),
          ),
          const SizedBox(height: 16),
          ..._buildActionButtons(context),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  List<Widget> _buildActionButtons(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    return [
      BookmarkActionButton(
        text: "Add Current Page",
        onTap: () {
          context.read<BookmarkCubit>().add(
            BookmarkEntity(title: title, url: url),
          );
        },
      ),
      BookmarkActionButton(
        text: "Delete All Bookmarks",
        isDestructive: true,
        onTap: () {
          context.read<BookmarkCubit>().clearAllBookmarks();
        },
      ),
      // BookmarkActionButton(
      //   text: "Export to Files",
      //   onTap: () {
      //     // TODO: Export logic
      //   },
      // ),
      // Padding(
      //   padding: EdgeInsets.symmetric(horizontal: 16),
      //   child: Text(
      //     "You can manage the exported files in the system's Files app.",
      //     style: TextStyle(
      //       color: BrowserColors.getPrimaryTextColor(isDarkMode),
      //       fontSize: 13,
      //     ),
      //   ),
      // ),
      // const SizedBox(height: 12),
      // BookmarkActionButton(
      //   text: "Import from Files",
      //   onTap: () {
      //     // TODO: Import logic
      //   },
      // ),
      // Padding(
      //   padding: const EdgeInsets.symmetric(horizontal: 16),
      //   child: Text(
      //     "The imported bookmarks will be merged with the existing ones.",
      //     style: TextStyle(
      //       color: BrowserColors.getPrimaryTextColor(isDarkMode),
      //       fontSize: 13,
      //     ),
      //   ),
      // ),
    ];
  }
}
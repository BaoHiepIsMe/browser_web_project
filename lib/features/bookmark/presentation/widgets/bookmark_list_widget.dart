import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/features/bookmark/bookmark.dart';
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
    return Container(
      color: Colors.grey[100],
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
                color: Colors.grey[100],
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
    return Container(
      color: Colors.grey[100],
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
      BookmarkActionButton(
        text: "Export to Files",
        onTap: () {
          // TODO: Export logic
        },
      ),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          "You can manage the exported files in the system's Files app.",
          style: TextStyle(
            color: Colors.black,
            fontSize: 13,
          ),
        ),
      ),
      const SizedBox(height: 12),
      BookmarkActionButton(
        text: "Import from Files",
        onTap: () {
          // TODO: Import logic
        },
      ),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          "The imported bookmarks will be merged with the existing ones.",
          style: TextStyle(
            color: Colors.black,
            fontSize: 13,
          ),
        ),
      ),
    ];
  }
}
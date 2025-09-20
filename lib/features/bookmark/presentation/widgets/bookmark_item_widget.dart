import 'package:browser_web_project/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/features/bookmark/bookmark.dart';
import 'package:browser_web_project/features/browser/browser.dart';

class BookmarkItemWidget extends StatelessWidget {
  final BookmarkEntity bookmark;
  final bool isEditMode;
  final VoidCallback onEdit;

  const BookmarkItemWidget({
    super.key,
    required this.bookmark,
    required this.isEditMode,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    // Shared container decoration
    final containerDecoration = BoxDecoration(
      borderRadius: BorderRadius.circular(12),
    );

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: containerDecoration,
      child: isEditMode ? 
        _buildEditModeItem(context, containerDecoration) :
        _buildNormalModeItem(context, containerDecoration),
    );
  }

  Widget _buildEditModeItem(BuildContext context, BoxDecoration containerDecoration) {
    return GestureDetector(
      onTap: () => _navigateToUrl(context),
      child: Container(
        decoration: containerDecoration.copyWith(color: Colors.white),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            // Delete button in edit mode
            _buildDeleteButton(context),
            const SizedBox(width: 12),
            const Icon(Icons.bookmark, color: Colors.blue),
            const SizedBox(width: 10),
            _buildBookmarkContent(),
            // Edit button in edit mode
            _buildEditButton(),
            // Reorder handle in edit mode - more prominent
            _buildReorderHandle(),
          ],
        ),
      ),
    );
  }

  Widget _buildNormalModeItem(BuildContext context, BoxDecoration containerDecoration) {
    return Dismissible(
      key: Key(bookmark.url),
      direction: DismissDirection.endToStart,
      confirmDismiss: (direction) => _showDeleteConfirmation(context),
      background: _buildDismissBackground(containerDecoration),
      onDismissed: (direction) => _onDismissed(context),
      child: GestureDetector(
        onTap: () => _navigateToUrl(context),
        child: Container(
          decoration: containerDecoration.copyWith(color: Colors.white),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              const Icon(Icons.bookmark, color: Colors.blue),
              const SizedBox(width: 10),
              _buildBookmarkContent(),
              // Subtle info icon to indicate swipe action - now editable
              GestureDetector(
                onTap: onEdit,
                child: Icon(
                  Icons.info_outline,
                  color: AppColors.activeBlue,
                  size: 25,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeleteButton(BuildContext context) {
    return GestureDetector(
      onTap: () => _showDeleteDialog(context),
      child: Container(
        width: 28,
        height: 28,
        decoration: const BoxDecoration(
          color: Colors.red,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.remove,
          color: Colors.white,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildBookmarkContent() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            bookmark.title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          Text(
            bookmark.url,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13, color: Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _buildEditButton() {
    return GestureDetector(
      onTap: onEdit,
      child: Container(
        padding: const EdgeInsets.all(8),
        child: Icon(
          Icons.edit,
          color: AppColors.activeBlue,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildReorderHandle() {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Icon(
        Icons.drag_handle,
        color: Colors.grey.shade500,
        size: 24,
      ),
    );
  }

  Widget _buildDismissBackground(BoxDecoration containerDecoration) {
    return Container(
      decoration: containerDecoration.copyWith(color: Colors.red),
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Delete',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToUrl(BuildContext context) {
    final url = bookmark.url;
    if (url.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen(url: url)),
      );
    }
  }

  Future<bool?> _showDeleteConfirmation(BuildContext context) async {
    return await CommonDialog.showConfirmation(
      context: context,
      title: 'Delete Bookmark',
      message: 'Are you sure you want to delete "${bookmark.title}"?',
      confirmText: 'Delete',
      icon: Icons.bookmark_remove,
      isDestructive: true,
    );
  }

  void _showDeleteDialog(BuildContext context) async {
    final confirmed = await CommonDialog.showConfirmation(
      context: context,
      title: 'Delete Bookmark',
      message: 'Are you sure you want to delete "${bookmark.title}"?',
      confirmText: 'Delete',
      icon: Icons.bookmark_remove,
      isDestructive: true,
    );

    if (confirmed == true && context.mounted) {
      context.read<BookmarkCubit>().remove(bookmark.url);
    }
  }

  void _onDismissed(BuildContext context) {
    context.read<BookmarkCubit>().remove(bookmark.url);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Bookmark "${bookmark.title}" deleted'),
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.red,
        action: SnackBarAction(
          label: 'Undo',
          textColor: Colors.white,
          onPressed: () {
            context.read<BookmarkCubit>().add(bookmark);
          },
        ),
      ),
    );
  }
}
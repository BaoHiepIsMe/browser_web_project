import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/features/bookmark/bookmark.dart';
import 'package:browser_web_project/features/browser/browser.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:provider/provider.dart';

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
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: isEditMode ? 
        _buildEditModeItem(context) :
        _buildNormalModeItem(context),
    );
  }

  Widget _buildEditModeItem(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Container(
      decoration: BoxDecoration(
        color: BrowserColors.getCardColor(isDarkMode),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // Bookmark icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: BrowserColors.getAccentColor(isDarkMode).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                
              ),
              child: Icon(
                Icons.bookmark,
                color: BrowserColors.getAccentColor(isDarkMode),
                size: 20,
              ),
            ),
            const SizedBox(width: 8),
            // Bookmark content
            Expanded(
              child: GestureDetector(
                onTap: () => _navigateToUrl(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bookmark.title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: BrowserColors.getPrimaryTextColor(isDarkMode),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      bookmark.url,
                      style: TextStyle(
                        fontSize: 13,
                        color: BrowserColors.getSecondaryTextColor(isDarkMode),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Action buttons in edit mode
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.info_outline, 
                    size: 18,
                    color: BrowserColors.getSecondaryTextColor(isDarkMode),
                  ),
                  onPressed: onEdit,
                  tooltip: context.l10n.edit,
                  padding: const EdgeInsets.all(4),
                  constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                ),
                IconButton(
                  icon: Icon(
                    Icons.remove, 
                    size: 18,
                    color: BrowserColors.getSecondaryTextColor(isDarkMode),
                  ),
                  onPressed: () => _showDeleteDialog(context),
                  tooltip: context.l10n.delete,
                  padding: const EdgeInsets.all(4),
                  constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                ),
                IconButton(
                  icon: const Icon(Icons.drag_handle, size: 18),
                  onPressed: null,
                  tooltip: context.l10n.dragToReorder,
                  padding: const EdgeInsets.all(4),
                  constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNormalModeItem(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    
    return Dismissible(
      key: Key(bookmark.url),
      direction: DismissDirection.endToStart,
      confirmDismiss: (direction) => _showDeleteConfirmation(context),
      background: _buildDismissBackground(context),
      onDismissed: (direction) => _onDismissed(context),
      child: Container(
        decoration: BoxDecoration(
          color: BrowserColors.getCardColor(isDarkMode),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: GestureDetector(
            onTap: () => _navigateToUrl(context),
            child: Row(
              children: [
                // Bookmark icon
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    Icons.bookmark,
                    color: iconColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 8),
                // Bookmark content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bookmark.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: BrowserColors.getPrimaryTextColor(isDarkMode),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        bookmark.url,
                        style: TextStyle(
                          fontSize: 13,
                          color: BrowserColors.getSecondaryTextColor(isDarkMode),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                // Info button for editing
                IconButton(
                  icon: Icon(
                    Icons.info_outline,
                    color: iconColor,
                    size: 18,
                  ),
                  onPressed: onEdit,
                  tooltip: context.l10n.edit,
                  padding: const EdgeInsets.all(4),
                  constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDismissBackground(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            context.l10n.delete,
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
      title: context.l10n.deleteBookmark,
      message: '${context.l10n.deleteBookmarkConfirm} "${bookmark.title}"?',
      confirmText: context.l10n.delete,
      icon: Icons.bookmark_remove,
      isDestructive: true,
    );
  }

  void _showDeleteDialog(BuildContext context) async {
    final confirmed = await CommonDialog.showConfirmation(
      context: context,
      title: context.l10n.deleteBookmark,
      message: '${context.l10n.deleteBookmarkConfirm} "${bookmark.title}"?',
      confirmText: context.l10n.delete,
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
        content: Text('${context.l10n.bookmarkDeleted} "${bookmark.title}"'),
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.red,
        action: SnackBarAction(
          label: context.l10n.undo,
          textColor: Colors.white,
          onPressed: () {
            context.read<BookmarkCubit>().add(bookmark);
          },
        ),
      ),
    );
  }
}
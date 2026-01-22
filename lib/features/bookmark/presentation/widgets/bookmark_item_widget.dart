import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:flutter/material.dart';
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
    // Initialize SizeConfig for responsive sizing
    SizeConfig.init(context);

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: SizeConfig.padding,
        vertical: SizeConfig.heightPercent(0.5),
      ),
      child:
          isEditMode
              ? _buildEditModeItem(context)
              : _buildNormalModeItem(context),
    );
  }

  Widget _buildEditModeItem(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    // Responsive values
    final borderRadius = SizeConfig.borderRadius;
    final padding = SizeConfig.padding;
    final verticalPadding = SizeConfig.heightPercent(1.4);
    final iconContainerSize = SizeConfig.scaledIconSize(40);
    final iconSize = SizeConfig.scaledIconSize(20);
    final spacing = SizeConfig.widthPercent(2);
    final titleFontSize = SizeConfig.fontSize('body');
    final urlFontSize = SizeConfig.fontSize('caption');
    final actionIconSize = SizeConfig.scaledIconSize(18);
    final actionButtonSize = SizeConfig.scaledIconSize(28);

    return Container(
      decoration: BoxDecoration(
        color: BrowserColors.getCardColor(isDarkMode),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: padding,
          vertical: verticalPadding,
        ),
        child: Row(
          children: [
            // Bookmark icon
            Container(
              width: iconContainerSize,
              height: iconContainerSize,
              decoration: BoxDecoration(
                color: themeProvider.selectedColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(iconContainerSize / 2),
              ),
              child: Icon(
                Icons.bookmark,
                color: themeProvider.selectedColor,
                size: iconSize,
              ),
            ),
            SizedBox(width: spacing),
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
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.w500,
                        color: BrowserColors.getPrimaryTextColor(isDarkMode),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: SizeConfig.heightPercent(0.2)),
                    Text(
                      bookmark.url,
                      style: TextStyle(
                        fontSize: urlFontSize,
                        color: BrowserColors.getSecondaryTextColor(isDarkMode),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: SizeConfig.widthPercent(3)),
            // Action buttons in edit mode
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.info_outline,
                    size: actionIconSize,
                    color: BrowserColors.getSecondaryTextColor(isDarkMode),
                  ),
                  onPressed: onEdit,
                  tooltip: context.l10n.edit,
                  padding: EdgeInsets.all(SizeConfig.widthPercent(1)),
                  constraints: BoxConstraints(
                    minWidth: actionButtonSize,
                    minHeight: actionButtonSize,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.remove,
                    size: actionIconSize,
                    color: BrowserColors.getSecondaryTextColor(isDarkMode),
                  ),
                  onPressed: () => _showDeleteDialog(context),
                  tooltip: context.l10n.delete,
                  padding: EdgeInsets.all(SizeConfig.widthPercent(1)),
                  constraints: BoxConstraints(
                    minWidth: actionButtonSize,
                    minHeight: actionButtonSize,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.drag_handle, size: actionIconSize),
                  onPressed: null,
                  tooltip: context.l10n.dragToReorder,
                  padding: EdgeInsets.all(SizeConfig.widthPercent(1)),
                  constraints: BoxConstraints(
                    minWidth: actionButtonSize,
                    minHeight: actionButtonSize,
                  ),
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
    final iconColor = themeProvider.selectedColor;

    // Responsive values
    final borderRadius = SizeConfig.borderRadius;
    final padding = SizeConfig.padding;
    final verticalPadding = SizeConfig.heightPercent(1.4);
    final iconContainerSize = SizeConfig.scaledIconSize(40);
    final iconSize = SizeConfig.scaledIconSize(20);
    final spacing = SizeConfig.widthPercent(2);
    final titleFontSize = SizeConfig.fontSize('body');
    final urlFontSize = SizeConfig.fontSize('caption');
    final actionIconSize = SizeConfig.scaledIconSize(18);
    final actionButtonSize = SizeConfig.scaledIconSize(28);

    return Dismissible(
      key: Key(bookmark.url),
      direction: DismissDirection.endToStart,
      confirmDismiss: (direction) => _showDeleteConfirmation(context),
      background: _buildDismissBackground(context),
      onDismissed: (direction) => _onDismissed(context),
      child: Container(
        decoration: BoxDecoration(
          color: BrowserColors.getCardColor(isDarkMode),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: padding,
            vertical: verticalPadding,
          ),
          child: GestureDetector(
            onTap: () => _navigateToUrl(context),
            child: Row(
              children: [
                // Bookmark icon
                Container(
                  width: iconContainerSize,
                  height: iconContainerSize,
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(iconContainerSize / 2),
                  ),
                  child: Icon(Icons.bookmark, color: iconColor, size: iconSize),
                ),
                SizedBox(width: spacing),
                // Bookmark content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bookmark.title,
                        style: TextStyle(
                          fontSize: titleFontSize,
                          fontWeight: FontWeight.w500,
                          color: BrowserColors.getPrimaryTextColor(isDarkMode),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: SizeConfig.heightPercent(0.2)),
                      Text(
                        bookmark.url,
                        style: TextStyle(
                          fontSize: urlFontSize,
                          color: BrowserColors.getSecondaryTextColor(
                            isDarkMode,
                          ),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: SizeConfig.widthPercent(3)),
                // Info button for editing
                IconButton(
                  icon: Icon(
                    Icons.info_outline,
                    color: iconColor,
                    size: actionIconSize,
                  ),
                  onPressed: onEdit,
                  tooltip: context.l10n.edit,
                  padding: EdgeInsets.all(SizeConfig.widthPercent(1)),
                  constraints: BoxConstraints(
                    minWidth: actionButtonSize,
                    minHeight: actionButtonSize,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDismissBackground(BuildContext context) {
    final borderRadius = SizeConfig.borderRadius;
    final deleteFontSize = SizeConfig.fontSize('h3');

    return Container(
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      alignment: Alignment.centerRight,
      padding: EdgeInsets.only(right: SizeConfig.widthPercent(5)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            context.l10n.delete,
            style: TextStyle(
              color: Colors.white,
              fontSize: deleteFontSize,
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

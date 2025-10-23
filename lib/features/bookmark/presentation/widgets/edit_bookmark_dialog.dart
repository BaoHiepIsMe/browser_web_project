import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:browser_web_project/features/bookmark/bookmark.dart';

class EditBookmarkDialog extends StatefulWidget {
  final BookmarkEntity bookmark;

  const EditBookmarkDialog({
    super.key,
    required this.bookmark,
  });

  @override
  State<EditBookmarkDialog> createState() => _EditBookmarkDialogState();

  static Future<void> show(BuildContext context, BookmarkEntity bookmark) async {
    final result = await CommonDialog.showMultiInput(
      context: context,
      title: context.l10n.editBookmark,
      icon: Icons.edit,
      fields: [
        InputField(
          key: 'title',
          label: context.l10n.bookmarkTitle,
          initialValue: bookmark.title,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return context.l10n.pleaseEnterTitle;
            }
            return null;
          },
        ),
        InputField(
          key: 'url',
          label: context.l10n.bookmarkUrl,
          initialValue: bookmark.url,
          keyboardType: TextInputType.url,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return context.l10n.pleaseEnterUrl;
            }
            return null;
          },
        ),
      ],
    );

    if (result != null && context.mounted) {
      final updatedBookmark = BookmarkEntity(
        title: result['title']!,
        url: result['url']!,
      );
      
      context.read<BookmarkCubit>().updateBookmark(bookmark.url, updatedBookmark);
    }
  }
}

class _EditBookmarkDialogState extends State<EditBookmarkDialog> {
  late final TextEditingController titleController;
  late final TextEditingController urlController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.bookmark.title);
    urlController = TextEditingController(text: widget.bookmark.url);
  }

  @override
  void dispose() {
    titleController.dispose();
    urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Bookmark'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(
              labelText: 'Title',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: urlController,
            decoration: const InputDecoration(
              labelText: 'URL',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.cancel),
        ),
        TextButton(
          onPressed: _saveBookmark,
          child: Text(context.l10n.save),
        ),
      ],
    );
  }

  void _saveBookmark() {
    final updatedBookmark = BookmarkEntity(
      title: titleController.text.trim(),
      url: urlController.text.trim(),
    );
    
    if (updatedBookmark.title.isNotEmpty && updatedBookmark.url.isNotEmpty) {
      context.read<BookmarkCubit>().updateBookmark(widget.bookmark.url, updatedBookmark);
      Navigator.of(context).pop();
    }
  }
}
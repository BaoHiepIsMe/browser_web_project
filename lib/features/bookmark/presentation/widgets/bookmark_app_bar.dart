import 'package:flutter/material.dart';

class BookmarkAppBar extends StatelessWidget {
  final bool isEditMode;
  final VoidCallback onToggleEditMode;

  const BookmarkAppBar({
    super.key,
    required this.isEditMode,
    required this.onToggleEditMode,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Text(
              'Bookmarks',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          TextButton(
            onPressed: onToggleEditMode,
            child: Text(
              isEditMode ? "Done" : "Edit", 
              style: const TextStyle(color: Colors.blue)
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:browser_web_project/features/browser/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';

class BookmarksScreen extends StatelessWidget {
  final List<Map<String, String>> bookmarks = [
    {"title": "Apple", "url": "https://www.apple.com/"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: ListView(
                children: [
                  ...bookmarks.map((bookmark) => _buildBookmarkItem(bookmark, context)).toList(),
                  const SizedBox(height: 16),
                  _buildActionButton("Add Current Page", onTap: () {
                    // TODO: Add bookmark logic
                  }),
                  _buildActionButton("Delete All Bookmarks", isDestructive: true, onTap: () {
                    // TODO: Delete logic
                  }),
                  _buildActionButton("Export to Files", onTap: () {
                    // TODO: Export logic
                  }),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "You can manage the exported files in the system's Files app.",
                      style: TextStyle(color: Colors.black, fontSize: 13),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildActionButton("Import from Files", onTap: () {
                    // TODO: Import logic
                  }),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "The imported bookmarks will be merged with the existing ones.",
                      style: TextStyle(color: Colors.black, fontSize: 13),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.close, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Text(
              'Bookmarks',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
            ),
          ),
          TextButton(
            onPressed: () {
              // TODO: Edit logic
            },
            child: Text("Edit", style: TextStyle(color: Colors.blue)),
          )
        ],
      ),
    );
  }

  Widget _buildBookmarkItem(Map<String, String> bookmark, BuildContext context) {
  return GestureDetector(
    onTap: () {
      final url = bookmark["url"];
      if (url != null && url.isNotEmpty) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HomeScreen(url: url),
          ),
        );
      }
    },
    child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.bookmark, color: Colors.blue),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  bookmark["title"] ?? "",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                ),
                Text(
                  bookmark["url"] ?? "",
                  style: const TextStyle(fontSize: 13, color: Colors.black),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.blue),
            onPressed: () {
              // TODO: Show info popup nếu cần
            },
          ),
        ],
      ),
    ),
  );
}


  Widget _buildActionButton(String text, {bool isDestructive = false, required VoidCallback onTap}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: isDestructive ? Colors.red : Colors.blue,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onPressed: onTap,
        child: Text(text, style: TextStyle(fontWeight: FontWeight.w500)),
      ),
    );
  }
}

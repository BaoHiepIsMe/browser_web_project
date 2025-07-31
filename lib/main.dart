import 'package:browser_web_project/features/browser/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/features/bookmark/presentation/screens/bookmarks_screen.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Web Browser",
      theme: ThemeData(useMaterial3: true),
      routes: {
    '/bookmarks': (context) => BookmarksScreen(),
  },
      home: HomeScreen(url: 'https://www.google.com'),
    );
  }
}

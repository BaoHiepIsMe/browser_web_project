import 'package:browser_web_project/features/browser/presentation/function_inweb/webview_controller.dart';
import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final Function(List<String>) onTyping;
  final Function(String) onSubmitted;

  const SearchBarWidget({
    super.key,
    required this.controller,
    required this.onTyping,
    required this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.lock, size: 18, color: Colors.grey),
          suffixIcon: IconButton(
            icon: const Icon(Icons.arrow_forward_ios, size: 18),
            onPressed: () => onSubmitted(controller.text),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        ),
        onChanged: (val) async {
          if (val.isNotEmpty) {
            final suggestions = await fetchGoogleSuggestions(val);
            onTyping(suggestions);
          } else {
            onTyping([]);
          }
        },
        onSubmitted: (val) => onSubmitted(val),
      ),
    );
  }
}

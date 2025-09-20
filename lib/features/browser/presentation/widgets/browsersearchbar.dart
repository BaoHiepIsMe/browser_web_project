import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BrowserSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final bool isSearchFocused;
  final VoidCallback onTap;
  final Function(String) onChanged;
  final VoidCallback onSubmitted;
  final VoidCallback onClear;
  final VoidCallback onCancel;

  const BrowserSearchBar({
    super.key,
    required this.controller,
    required this.isSearchFocused,
    required this.onTap,
    required this.onChanged,
    required this.onSubmitted,
    required this.onClear,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: const Color.fromRGBO(230, 229, 233, 1),
            ),
            child: Row(
              children: [
                const SizedBox(width: 6),
                Expanded(
                  child: TextField(
                    controller: controller,
                    textAlignVertical: TextAlignVertical.center,
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      isDense: true,
                      hintText: 'Nhập URL hoặc từ khóa...',
                    ),
                    onTap: onTap,
                    onChanged: onChanged,
                    onSubmitted: (_) => onSubmitted(),
                  ),
                ),
                if (isSearchFocused)
                  GestureDetector(
                    onTap: onClear,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      child: const Icon(
                        Icons.close,
                        size: 18,
                        color: Colors.grey,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        // Animated Cancel button
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          width: isSearchFocused ? 80 : 0,
          constraints: const BoxConstraints(
            minHeight: 0,
            maxHeight: 48,
          ),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: isSearchFocused ? 1.0 : 0.0,
            child: Container(
              margin: const EdgeInsets.only(left: 8),
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: onCancel,
                child: const Text(
                  'Cancel',
                  style: TextStyle(
                    color: CupertinoColors.activeBlue,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  overflow: TextOverflow.clip,
                  maxLines: 1,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
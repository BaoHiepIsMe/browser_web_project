import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:provider/provider.dart';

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
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final searchBarColor = themeProvider.getSearchBarColor(isDarkMode);
    final iconColor = themeProvider.getIconColor(isDarkMode);
    final textColor = themeProvider.getTextColor(isDarkMode);
    
    return Row(
      children: [
        Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            height: 48, // Fixed height cho consistency
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spacing12,
              
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: searchBarColor,
              border: Border.all(
                color: themeProvider.isSolidTheme 
                  ? Colors.white.withOpacity(0.3)
                  : BrowserColors.getBorderColor(isDarkMode),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                
                Expanded(
                  child: TextField(
                    controller: controller,
                    textAlignVertical: TextAlignVertical.center,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      isDense: true,
                      hintText: context.l10n.searchOrUrl,
                      hintStyle: TextStyle(
                        color: BrowserColors.getSecondaryTextColor(isDarkMode),
                        fontSize: 14,
                      ),
                    ),
                    onTap: () {
                      onTap(); // Gọi callback ban đầu
                      // Select all text khi tap vào searchbar
                      controller.selection = TextSelection(
                        baseOffset: 0,
                        extentOffset: controller.text.length,
                      );
                    },
                    onChanged: onChanged,
                    onSubmitted: (_) => onSubmitted(),
                  ),
                ),
                if (isSearchFocused)
                  GestureDetector(
                    onTap: onClear,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      child: Icon(
                        Icons.close,
                        size: 18,
                        color: iconColor,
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
          constraints: const BoxConstraints(minHeight: 0, maxHeight: 48),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: isSearchFocused ? 1.0 : 0.0,
            child: Container(
              margin: const EdgeInsets.only(left: 8),
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: onCancel,
                child: Text(
                  context.l10n.cancel,
                  style: TextStyle(
                    color: iconColor,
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

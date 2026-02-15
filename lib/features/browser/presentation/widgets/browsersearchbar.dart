import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/theme/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:provider/provider.dart';

class BrowserSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final bool isSearchFocused;
  final VoidCallback onTap;
  final Function(String) onChanged;
  final VoidCallback onSubmitted;
  final VoidCallback onClear;
  final VoidCallback onCancel;
  final bool compact;

  const BrowserSearchBar({
    super.key,
    required this.controller,
    required this.isSearchFocused,
    required this.onTap,
    required this.onChanged,
    required this.onSubmitted,
    required this.onClear,
    required this.onCancel,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // ✅ Initialize responsive
    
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
            height: compact
                ? SizeConfig.buttonHeight * 0.6 // ✅ Compact for landscape
                : isSearchFocused
                    ? SizeConfig.buttonHeight // ✅ Taller when focused
                    : SizeConfig.buttonHeight * 0.75, // ✅ Compact when unfocused
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.padding, // ✅ Responsive padding
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(SizeConfig.borderRadius * 2), // ✅ Responsive border radius (20dp equivalent)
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
                if (!isSearchFocused)
                  Padding(
                    padding: EdgeInsets.only(right: SizeConfig.widthPercent(1)),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(SizeConfig.borderRadius * 0.5),
                      child: Image.asset(
                        'images/ic.png',
                        width: SizeConfig.scaledIconSize(30),
                        height: SizeConfig.scaledIconSize(30),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                Expanded(
                  child: TextField(
                    controller: controller,
                    textAlignVertical: TextAlignVertical.center,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: textColor,
                      fontSize: AppStyles.fontSize14, // ✅ Responsive font size
                      fontWeight: FontWeight.w400,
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
                        fontSize: SizeConfig.fontSize('caption'), // ✅ Responsive hint font size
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
                      padding: EdgeInsets.all(SizeConfig.widthPercent(1)), // ✅ Responsive padding
                      child: Icon(
                        Icons.close,
                        size: SizeConfig.scaledIconSize(18), // ✅ Responsive icon size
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
          width: isSearchFocused ? SizeConfig.widthPercent(20) : 0, // ✅ Responsive width (20% of screen)
          constraints: BoxConstraints(
            minHeight: 0, 
            maxHeight: SizeConfig.buttonHeight * 0.95, // ✅ Compact max height
          ),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: isSearchFocused ? 1.0 : 0.0,
            child: Container(
              margin: EdgeInsets.only(left: SizeConfig.widthPercent(2)), // ✅ Responsive margin
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: onCancel,
                child: Text(
                  context.l10n.cancel,
                  style: TextStyle(
                    color: iconColor,
                    fontSize: SizeConfig.fontSize('body'), // ✅ Responsive font size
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

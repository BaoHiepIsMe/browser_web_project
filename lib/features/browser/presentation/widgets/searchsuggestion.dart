import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';

class SearchSuggestions extends StatelessWidget {
  final List<String> suggestions;
  final double topPosition;
  final Function(String) onSuggestionTap;

  const SearchSuggestions({
    super.key,
    required this.suggestions,
    required this.topPosition,
    required this.onSuggestionTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Positioned(
      top: topPosition,
      left: 12,
      right: 12,
      child: Material(
        elevation: isDarkMode ? 4 : 2,
        shadowColor: BrowserColors.getShadowColor(isDarkMode),
        borderRadius: BorderRadius.circular(8),
        color: BrowserColors.getCardColor(isDarkMode),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: BrowserColors.getBorderColor(isDarkMode),
              width: 1,
            ),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 250),
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: suggestions.length,
              separatorBuilder: (_, __) => Divider(
                height: 1,
                color: BrowserColors.getBorderColor(isDarkMode),
              ),
              itemBuilder: (context, index) {
                final suggestion = suggestions[index];
                return ListTile(
                  dense: true,
                  title: Text(
                    suggestion,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: BrowserColors.getPrimaryTextColor(isDarkMode),
                    ),
                  ),
                  onTap: () => onSuggestionTap(suggestion),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

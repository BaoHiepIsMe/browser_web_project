import 'package:flutter/material.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';

class SearchSuggestions extends StatelessWidget {
  final List<String> suggestions;
  final double topPosition;
  final Function(String) onSuggestionTap;
  final String searchQuery;

  const SearchSuggestions({
    super.key,
    required this.suggestions,
    required this.topPosition,
    required this.onSuggestionTap,
    required this.searchQuery,
  });

  // Method to create highlighted text with bold matching characters
  TextSpan _buildHighlightedText(String text, String query, Color textColor) {
    if (query.isEmpty) {
      return TextSpan(
        text: text,
        style: TextStyle(color: textColor),
      );
    }

    final List<TextSpan> spans = [];
    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();
    
    // Find the start index of the query in the text
    final matchIndex = lowerText.indexOf(lowerQuery);
    
    if (matchIndex == -1) {
      // No match found, return normal text
      return TextSpan(
        text: text,
        style: TextStyle(color: textColor, fontWeight: FontWeight.normal),
      );
    }
    
    // Add text before match
    if (matchIndex > 0) {
      spans.add(TextSpan(
        text: text.substring(0, matchIndex),
        style: TextStyle(color: textColor, fontWeight: FontWeight.normal),
      ));
    }
    
    // Add matched text in bold
    spans.add(TextSpan(
      text: text.substring(matchIndex, matchIndex + query.length),
      style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
    ));
    
    // Add text after match
    if (matchIndex + query.length < text.length) {
      spans.add(TextSpan(
        text: text.substring(matchIndex + query.length),
        style: TextStyle(color: textColor, fontWeight: FontWeight.normal),
      ));
    }

    return TextSpan(children: spans);
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // ✅ Initialize responsive
    
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Positioned(
      top: topPosition,
      left: SizeConfig.padding, // ✅ Responsive left position
      right: SizeConfig.widthPercent(23), // ✅ Responsive right position (23% for cancel button)
      child: Material(
        elevation: 8,
        shadowColor: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(SizeConfig.borderRadius), // ✅ Responsive border radius
        color: isDarkMode 
            ? Colors.grey[900]!.withOpacity(0.95)
            : Colors.white.withOpacity(0.95),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(SizeConfig.borderRadius), // ✅ Responsive border radius
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: SizeConfig.heightPercent(50)), // ✅ Responsive max height (50% of screen)
            child: ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: suggestions.length,
              itemBuilder: (context, index) {
                final suggestion = suggestions[index];
                final textColor = isDarkMode ? Colors.white : Colors.black87;
                
                return InkWell(
                  onTap: () => onSuggestionTap(suggestion),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.padding, // ✅ Responsive horizontal padding
                      vertical: SizeConfig.padding * 0.75, // ✅ Responsive vertical padding
                    ),
                    child: Row(
                      children: [
                        // Search icon on the left
                        Icon(
                          Icons.search,
                          size: SizeConfig.scaledIconSize(24), // ✅ Responsive icon size
                          color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                        ),
                        SizedBox(width: SizeConfig.padding), // ✅ Responsive spacing
                        
                        // Suggestion text in the middle
                        Expanded(
                          child: RichText(
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            text: _buildHighlightedText(suggestion, searchQuery, textColor),
                          ),
                        ),
                        
                        SizedBox(width: SizeConfig.padding * 0.75), // ✅ Responsive spacing
                        
                        // Arrow icon on the right
                        Icon(
                          Icons.north_west,
                          size: SizeConfig.scaledIconSize(20), // ✅ Responsive icon size
                          color: Colors.blue,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

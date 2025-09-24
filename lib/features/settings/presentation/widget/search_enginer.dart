import 'package:flutter/material.dart';
import '../../../../core/theme/browser_colors.dart';

class SearchEnginer extends StatelessWidget {
  const SearchEnginer({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Padding(
      padding: EdgeInsets.only(bottom: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 50,
            width: double.infinity,
            decoration: BoxDecoration(
              color: BrowserColors.getCardColor(isDarkMode),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Icon(Icons.search, size: 20, color: BrowserColors.getAccentColor(isDarkMode)),
                      ),
                      Text(
                        "Search Engine",
                        style: TextStyle(fontSize: 20, color: BrowserColors.getPrimaryTextColor(isDarkMode)),
                      ),
                    ],
                  ),
                ),
                Container(
                  child: Row(
                    children: [
                      Text(
                        "Google",
                        style: TextStyle(color: BrowserColors.getPrimaryTextColor(isDarkMode)),
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Icon(Icons.chevron_right, color: BrowserColors.getSecondaryTextColor(isDarkMode)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              "Used for search terms entered in the address bar",
              style: TextStyle(color: BrowserColors.getSecondaryTextColor(isDarkMode)),
            ),
          ),
        ],
      ),
    );
  }
}

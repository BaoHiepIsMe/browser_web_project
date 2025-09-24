import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';

class DeleteAllData extends StatelessWidget {
  const DeleteAllData({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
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
              border: Border.all(
                color: BrowserColors.getBorderColor(isDarkMode),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Icon(
                          Icons.delete_outline_rounded,
                          size: 23,
                          color: isDarkMode ? BrowserColors.darkError : BrowserColors.lightError,
                        ),
                      ),
                      Text(
                        "Delete All Data",
                        style: TextStyle(
                          fontSize: 20, 
                          color: isDarkMode ? BrowserColors.darkError : BrowserColors.lightError,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: Icon(
                    Icons.chevron_right, 
                    color: BrowserColors.getSecondaryTextColor(isDarkMode),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'Deletes all saved data except bookmarks and settings.',
              style: TextStyle(
                color: BrowserColors.getSecondaryTextColor(isDarkMode),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

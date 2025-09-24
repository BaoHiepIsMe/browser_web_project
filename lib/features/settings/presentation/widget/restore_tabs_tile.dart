import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';

class RestoreTabsTile extends StatefulWidget {
  const RestoreTabsTile({super.key});

  @override
  _RestoreTabsTileState createState() => _RestoreTabsTileState();
}

class _RestoreTabsTileState extends State<RestoreTabsTile> {
  bool restoreTabs = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Padding(
      padding: EdgeInsets.fromLTRB(0, 0, 0, 25),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: BrowserColors.getCardColor(isDarkMode),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: BrowserColors.getBorderColor(isDarkMode),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(
                        Icons.grid_view,
                        color: BrowserColors.getAccentColor(isDarkMode),
                        size: 20,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Restore Tabs on Start-up',
                        style: TextStyle(
                          fontSize: 20,
                          color: BrowserColors.getPrimaryTextColor(isDarkMode),
                        ),
                      ),
                    ),
                    Switch(
                      value: restoreTabs,
                      activeColor: BrowserColors.getAccentColor(isDarkMode),
                      onChanged: (val) {
                        setState(() => restoreTabs = val);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'Automatically saves all open tabs, and restores them at app start-up.',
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

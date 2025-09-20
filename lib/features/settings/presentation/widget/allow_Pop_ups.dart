import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';

class AllowPopUps extends StatefulWidget {
  const AllowPopUps({super.key});

  @override
  _AllowPopUpsState createState() => _AllowPopUpsState();
}

class _AllowPopUpsState extends State<AllowPopUps> {
  bool restoreTabs = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Padding(
      padding: EdgeInsets.fromLTRB(0, 0, 0, 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
              children: [
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(
                        Icons.horizontal_split_outlined,
                        color: BrowserColors.getAccentColor(isDarkMode),
                        size: 20,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Allow Pop-ups',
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
              'Requires app restart to take effect',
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

import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';

class AllowPopUps extends StatefulWidget {
  const AllowPopUps({super.key});

  @override
  _AllowPopUpsState createState() => _AllowPopUpsState();
}

class _AllowPopUpsState extends State<AllowPopUps> {
  bool restoreTabs = true;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Padding(
      padding: EdgeInsets.fromLTRB(0, 0, 0, SizeConfig.padding * 1.56), // 25
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: BrowserColors.getCardColor(isDarkMode),
              borderRadius: BorderRadius.circular(SizeConfig.borderRadius * 0.83), // 10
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
                      padding: EdgeInsets.symmetric(horizontal: SizeConfig.padding * 0.625), // 10
                      child: Icon(
                        Icons.horizontal_split_outlined,
                        color: BrowserColors.getAccentColor(isDarkMode),
                        size: SizeConfig.scaledIconSize(20),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Allow Pop-ups',
                        style: TextStyle(
                          fontSize: SizeConfig.fontSize('h2'), // 20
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
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.padding * 0.625), // 10
            child: Text(
              'Requires app restart to take effect',
              style: TextStyle(
                color: BrowserColors.getSecondaryTextColor(isDarkMode),
                fontSize: SizeConfig.fontSize('caption'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

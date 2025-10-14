import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/browser_colors.dart';
import '../../../../core/services/desktop_website_service.dart';

class RequestDesktopWebsite extends StatefulWidget {
  const RequestDesktopWebsite({super.key});

  @override
  _RequestDesktopWebsiteState createState() => _RequestDesktopWebsiteState();
}

class _RequestDesktopWebsiteState extends State<RequestDesktopWebsite> {
  bool requestDesktop = false;

  @override
  void initState() {
    super.initState();
    _loadDesktopPreference();
  }

  _loadDesktopPreference() async {
    final preference = await DesktopWebsiteService.getRequestDesktopWebsite();
    setState(() {
      requestDesktop = preference;
    });
  }

  _saveDesktopPreference(bool enabled) async {
    await DesktopWebsiteService.setRequestDesktopWebsite(enabled);
    setState(() {
      requestDesktop = enabled;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    
    return Padding(
      padding: EdgeInsets.fromLTRB(0, 0, 0, 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: BrowserColors.getCardColor(isDarkMode),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(
                        Icons.desktop_mac_outlined,
                        color: iconColor,
                        size: 20,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Request Desktop Website',
                        style: TextStyle(
                          fontSize: 20,
                          color: BrowserColors.getPrimaryTextColor(isDarkMode),
                        ),
                      ),
                    ),
                    Switch(
                      value: requestDesktop,
                      onChanged: (val) {
                        _saveDesktopPreference(val);
                      },
                      activeColor: iconColor,
                      inactiveThumbColor: BrowserColors.getSecondaryTextColor(isDarkMode),
                      inactiveTrackColor: BrowserColors.getBorderColor(isDarkMode),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'Video websites like YouTube usually work better in desktop mode in terms of Picture in Picture and playing music with device locked. However, not all websites work the same way, you may try turning on and off this switch to get the best results.',
              style: TextStyle(color: BrowserColors.getSecondaryTextColor(isDarkMode)),
            ),
          ),
        ],
      ),
    );
  }
}

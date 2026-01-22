import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/browser_colors.dart';
import '../../../../core/services/desktop_website_service.dart';
import '../../../../core/responsive/responsive.dart';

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
    SizeConfig.init(context); // ✅ Initialize responsive

    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.selectedColor;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        0,
        0,
        0,
        SizeConfig.padding * 1.56,
      ), // ✅ Responsive padding (25dp equivalent)
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: BrowserColors.getCardColor(isDarkMode),
              borderRadius: BorderRadius.circular(
                SizeConfig.borderRadius * 0.83,
              ), // ✅ Responsive border radius (10dp equivalent)
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.padding * 0.625,
                      ), // ✅ Responsive padding (10dp equivalent)
                      child: Icon(
                        Icons.desktop_mac_outlined,
                        color: iconColor,
                        size: SizeConfig.scaledIconSize(
                          20,
                        ), // ✅ Responsive icon size
                      ),
                    ),
                    Expanded(
                      child: Text(
                        context.l10n.requestDesktopWebsite,
                        style: TextStyle(
                          fontSize: SizeConfig.fontSize(
                            'h2',
                          ), // ✅ Responsive font size
                          color: BrowserColors.getPrimaryTextColor(isDarkMode),
                        ),
                      ),
                    ),
                    Switch(
                      value: requestDesktop,
                      onChanged: (val) {
                        _saveDesktopPreference(val);
                      },
                      activeThumbColor: iconColor,
                      inactiveThumbColor: BrowserColors.getSecondaryTextColor(
                        isDarkMode,
                      ),
                      inactiveTrackColor: BrowserColors.getBorderColor(
                        isDarkMode,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.padding * 0.625,
            ), // ✅ Responsive padding
            child: Text(
              context.l10n.requestDesktopDescription,
              style: TextStyle(
                color: BrowserColors.getSecondaryTextColor(isDarkMode),
                fontSize: SizeConfig.fontSize(
                  'caption',
                ), // ✅ Responsive font size
              ),
            ),
          ),
        ],
      ),
    );
  }
}

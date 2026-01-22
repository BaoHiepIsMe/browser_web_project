import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:browser_web_project/features/browser/services/popup_settings_service.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:provider/provider.dart';

class AllowPopUps extends StatefulWidget {
  const AllowPopUps({super.key});

  @override
  _AllowPopUpsState createState() => _AllowPopUpsState();
}

class _AllowPopUpsState extends State<AllowPopUps> {
  bool _allowPopups = true;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final allowPopups = await PopupSettingsService.instance.getAllowPopups();
    if (mounted) {
      setState(() {
        _allowPopups = allowPopups;
        _isLoading = false;
      });
    }
  }

  Future<void> _togglePopups(bool value) async {
    setState(() => _allowPopups = value);
    await PopupSettingsService.instance.setAllowPopups(value);

    if (mounted) {
      // Show snackbar to inform user
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            value
                ? context.l10n.popupsAllowedDescription
                : context.l10n.popupsBlockedDescription,
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(0, 0, 0, SizeConfig.padding * 1.56), // 25
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: BrowserColors.getCardColor(isDarkMode),
              borderRadius: BorderRadius.circular(
                SizeConfig.borderRadius * 0.83,
              ), // 10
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
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.padding * 0.625,
                      ), // 10
                      child: Icon(
                        Icons.open_in_new,
                        color: themeProvider.selectedColor,
                        size: SizeConfig.scaledIconSize(20),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        context.l10n.allowPopups,
                        style: TextStyle(
                          fontSize: SizeConfig.fontSize('h2'), // 20
                          color: BrowserColors.getPrimaryTextColor(isDarkMode),
                        ),
                      ),
                    ),
                    Switch(
                      value: _allowPopups,
                      activeThumbColor: BrowserColors.getAccentColor(
                        isDarkMode,
                      ),
                      inactiveThumbColor: BrowserColors.getSecondaryTextColor(
                        isDarkMode,
                      ),
                      inactiveTrackColor: BrowserColors.getBorderColor(
                        isDarkMode,
                      ),
                      onChanged: _togglePopups,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.padding * 0.625,
              vertical: SizeConfig.padding * 0.31,
            ), // 10, 5
            child: Text(
              _allowPopups
                  ? context.l10n.popupsAllowedDescription
                  : context.l10n.popupsBlockedDescription,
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

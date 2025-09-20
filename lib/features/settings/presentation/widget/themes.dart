import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/core/services/auto_theme_service.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';

class Themes extends StatefulWidget {
  const Themes({super.key});

  @override
  State<Themes> createState() => _ThemesState();
}

class _ThemesState extends State<Themes> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Consumer<AutoThemeService>(
      builder: (context, autoThemeService, child) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Theme section header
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
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Icon(
                            Icons.palette,
                            size: 20,
                            color: BrowserColors.getAccentColor(isDarkMode),
                          ),
                        ),
                        Text(
                          "Themes",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: BrowserColors.getPrimaryTextColor(isDarkMode),
                          ),
                        ),
                      ],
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
              
              // Description
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Text(
                  "Choose theme mode and auto dark mode settings.",
                  style: TextStyle(
                    color: BrowserColors.getSecondaryTextColor(isDarkMode),
                  ),
                ),
              ),
              
              // Auto Dark Mode switch
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: BrowserColors.getCardColor(isDarkMode),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: BrowserColors.getBorderColor(isDarkMode),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.brightness_auto,
                              color: BrowserColors.getAccentColor(isDarkMode),
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              "Auto Dark Mode",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: BrowserColors.getPrimaryTextColor(isDarkMode),
                              ),
                            ),
                          ],
                        ),
                        Switch(
                          value: autoThemeService.isAutoThemeEnabled,
                          onChanged: (value) {
                            autoThemeService.setAutoThemeEnabled(value);
                          },
                          activeColor: BrowserColors.getAccentColor(isDarkMode),
                          inactiveThumbColor: BrowserColors.getSecondaryTextColor(isDarkMode),
                          inactiveTrackColor: BrowserColors.getBorderColor(isDarkMode),
                        ),
                      ],
                    ),
                    if (autoThemeService.isAutoThemeEnabled) ...[
                      const SizedBox(height: 8),
                      Text(
                        "Dark mode theo thời gian mặt trời lặn",
                        style: TextStyle(
                          color: BrowserColors.getSecondaryTextColor(isDarkMode),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildAutoThemeInfo(autoThemeService),
                    ],
                  ],
                ),
              ),
              
              // Manual theme selection (chỉ hiện khi auto theme tắt)
              if (!autoThemeService.isAutoThemeEnabled) ...[
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: BrowserColors.getCardColor(isDarkMode),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: BrowserColors.getBorderColor(isDarkMode),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Manual Theme Selection",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: BrowserColors.getPrimaryTextColor(isDarkMode),
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildThemeOption(
                        context, 
                        autoThemeService,
                        ThemeMode.system,
                        "System Default",
                        Icons.settings,
                        "Follow system setting",
                      ),
                      _buildThemeOption(
                        context,
                        autoThemeService, 
                        ThemeMode.light,
                        "Light Mode",
                        Icons.light_mode,
                        "Always use light theme",
                      ),
                      _buildThemeOption(
                        context,
                        autoThemeService,
                        ThemeMode.dark,
                        "Dark Mode", 
                        Icons.dark_mode,
                        "Always use dark theme",
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildAutoThemeInfo(AutoThemeService autoThemeService) {
    final Map<String, dynamic> info = autoThemeService.getAutoThemeInfo();
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isDarkMode 
          ? BrowserColors.getAccentColor(isDarkMode).withOpacity(0.1)
          : BrowserColors.getAccentColor(isDarkMode).withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: BrowserColors.getAccentColor(isDarkMode).withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                info['isNight'] == true ? Icons.nightlight : Icons.wb_sunny,
                size: 16,
                color: info['isNight'] == true ? Colors.indigo : Colors.orange,
              ),
              const SizedBox(width: 5),
              Text(
                "Current: ${info['currentTheme']} mode",
                style: TextStyle(
                  color: BrowserColors.getPrimaryTextColor(isDarkMode),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          if (info['sunrise'] != null && info['sunset'] != null) ...[
            const SizedBox(height: 5),
            Text(
              "🌅 Sunrise: ${info['sunrise']} | 🌅 Sunset: ${info['sunset']}",
              style: TextStyle(
                fontSize: 11,
                color: BrowserColors.getPrimaryTextColor(isDarkMode),
              ),
            ),
          ],
          if (info['nextSwitchIn'] != null) ...[
            const SizedBox(height: 5),
            Text(
              "⏰ Next switch in: ${info['nextSwitchIn']}",
              style: TextStyle(
                fontSize: 11,
                color: BrowserColors.getAccentColor(isDarkMode),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildThemeOption(
    BuildContext context,
    AutoThemeService autoThemeService,
    ThemeMode themeMode,
    String title,
    IconData icon,
    String subtitle,
  ) {
    final bool isSelected = autoThemeService.currentThemeMode == themeMode;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: InkWell(
        onTap: () {
          autoThemeService.setManualThemeMode(themeMode);
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isSelected 
              ? BrowserColors.getAccentColor(isDarkMode).withOpacity(0.1) 
              : null,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected 
                ? BrowserColors.getAccentColor(isDarkMode)
                : BrowserColors.getBorderColor(isDarkMode),
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: isSelected 
                  ? BrowserColors.getAccentColor(isDarkMode)
                  : BrowserColors.getSecondaryTextColor(isDarkMode),
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: isSelected 
                          ? BrowserColors.getAccentColor(isDarkMode)
                          : BrowserColors.getPrimaryTextColor(isDarkMode),
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: BrowserColors.getSecondaryTextColor(isDarkMode),
                      ),
                    ),
                  ],
                ),
              ),
              if (isSelected)
                Icon(
                  Icons.check_circle,
                  color: BrowserColors.getAccentColor(isDarkMode),
                  size: 20,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

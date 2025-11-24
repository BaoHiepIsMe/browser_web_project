import 'package:browser_web_project/core/services/auto_theme_service.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';

class ThemeCustomScreen extends StatelessWidget {
  const ThemeCustomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final autoThemeService = Provider.of<AutoThemeService>(context);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDarkMode ? const Color(0xFF181A20) : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black;
    final subtitleColor = isDarkMode ? Colors.grey[400] : Colors.grey[700];
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(context.l10n.themes),
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  context.l10n.dynamicThemes,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: BrowserColors.getCardColor(isDarkMode),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    _themeButton(context, 'Blue', context.l10n.themeBlue, Icons.palette, Colors.blue, true, isDarkMode),
                    _themeButton(context, 'Orange', context.l10n.themeOrange, Icons.palette, Colors.orange, true, isDarkMode),
                    _themeButton(context, 'Green', context.l10n.themeGreen, Icons.palette, Colors.green, true, isDarkMode),
                    _themeButton(context, 'Purple', context.l10n.themePurple, Icons.palette, Colors.purple, true, isDarkMode),
                    _themeButton(context, 'Red', context.l10n.themeRed, Icons.palette, Colors.red, true, isDarkMode),
                    _themeButton(context, 'Teal', context.l10n.themeTeal, Icons.palette, Colors.teal, true, isDarkMode),
                    _themeButton(context, 'Indigo', context.l10n.themeIndigo, Icons.palette, Colors.indigo, true, isDarkMode),
                    _themeButton(context, 'Yellow', context.l10n.themeYellow, Icons.palette, Colors.yellow, true, isDarkMode),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                context.l10n.themeAutoChangeDescription,
                style: TextStyle(fontSize: 14, color: subtitleColor),
              ),
              const SizedBox(height: 32),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  context.l10n.solidThemes,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: BrowserColors.getCardColor(isDarkMode),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    _solidThemeButton(context, 'Solid Blue', context.l10n.solidBlue, Icons.palette, Colors.blue, true, isDarkMode),
                    _solidThemeButton(context, 'Solid Orange', context.l10n.solidOrange, Icons.palette, Colors.orange, true, isDarkMode),
                    _solidThemeButton(context, 'Solid Green', context.l10n.solidGreen, Icons.palette, Colors.green, true, isDarkMode),
                    _solidThemeButton(context, 'Solid Purple', context.l10n.solidPurple, Icons.palette, Colors.purple, true, isDarkMode),
                    _solidThemeButton(context, 'Solid Pink', context.l10n.solidPink, Icons.palette, Colors.pink, true, isDarkMode),
                    _solidThemeButton(context, 'Solid Spring', context.l10n.solidSpring, Icons.palette, Colors.lightGreen, true, isDarkMode),
                  ],
                ),
              ),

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
                        Expanded(
                          child: Row(
                            children: [
                              Icon(
                                Icons.brightness_auto,
                                color: BrowserColors.getAccentColor(isDarkMode),
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    context.l10n.autoDarkMode,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: BrowserColors.getPrimaryTextColor(isDarkMode),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: autoThemeService.isAutoThemeEnabled,
                          onChanged: (value) {
                            autoThemeService.setAutoThemeEnabled(value);
                          },
                          activeThumbColor: BrowserColors.getAccentColor(isDarkMode),
                          inactiveThumbColor: BrowserColors.getSecondaryTextColor(isDarkMode),
                          inactiveTrackColor: BrowserColors.getBorderColor(isDarkMode),
                        ),
                      ],
                    ),
                    if (autoThemeService.isAutoThemeEnabled) ...[
                      const SizedBox(height: 8),
                      Text(
                        context.l10n.autoDarkModeDescription,
                        style: TextStyle(
                          color: BrowserColors.getSecondaryTextColor(isDarkMode),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildAutoThemeInfo(context, autoThemeService),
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
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          context.l10n.manualThemeSelection,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: BrowserColors.getPrimaryTextColor(isDarkMode),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildThemeOption(
                        context, 
                        autoThemeService,
                        ThemeMode.system,
                        context.l10n.systemDefault,
                        Icons.settings,
                        context.l10n.followSystemSetting,
                      ),
                      _buildThemeOption(
                        context,
                        autoThemeService, 
                        ThemeMode.light,
                        context.l10n.lightMode,
                        Icons.light_mode,
                        context.l10n.alwaysLightTheme,
                      ),
                      _buildThemeOption(
                        context,
                        autoThemeService,
                        ThemeMode.dark,
                        context.l10n.darkMode, 
                        Icons.dark_mode,
                        context.l10n.alwaysDarkTheme,
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAutoThemeInfo(BuildContext context, AutoThemeService autoThemeService) {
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
                "${context.l10n.currentMode}: ${info['currentTheme']} ${context.l10n.mode}",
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
              "🌅 ${context.l10n.sunrise}: ${info['sunrise']} | 🌇 ${context.l10n.sunset}: ${info['sunset']}",
              style: TextStyle(
                fontSize: 11,
                color: BrowserColors.getPrimaryTextColor(isDarkMode),
              ),
            ),
          ],
          if (info['nextSwitchIn'] != null) ...[
            const SizedBox(height: 5),
            Text(
              "⏰ ${context.l10n.nextSwitchIn}: ${info['nextSwitchIn']}",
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
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isSelected 
                            ? BrowserColors.getAccentColor(isDarkMode)
                            : BrowserColors.getPrimaryTextColor(isDarkMode),
                        ),
                      ),
                    ),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: BrowserColors.getSecondaryTextColor(isDarkMode),
                        ),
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

  Widget _themeButton(BuildContext context, String internalName, String displayLabel, IconData icon, Color color, bool unlocked, bool isDarkMode) {
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final isSelected = themeProvider.selectedThemeName == internalName;
    
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected 
          ? color.withOpacity(0.2)
          : (isDarkMode ? const Color(0xFF23262F) : Colors.white),
        foregroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isSelected ? color : Colors.transparent,
            width: 2,
          ),
        ),
        elevation: 0,
      ),
      onPressed: unlocked ? () {
        themeProvider.setTheme(internalName, color, isSolid: false);
      } : null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isSelected) ...[
            const SizedBox(width: 8),
            Icon(Icons.check_circle , color: color, size: 18),
          ] else ...[
            Icon(icon, color: color),
          ],
          
          const SizedBox(width: 8),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(displayLabel, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
            ),
          ),
           
        ],
      ),
    );
  }

  Widget _solidThemeButton(BuildContext context, String internalName, String displayLabel, IconData icon, Color color, bool unlocked, bool isDarkMode) {
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final isSelected = themeProvider.selectedThemeName == internalName;
    
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected 
          ? color.withOpacity(0.2)
          : (isDarkMode ? const Color(0xFF23262F) : Colors.white),
        foregroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isSelected ? color : Colors.transparent,
            width: 2,
          ),
        ),
        elevation: 0,
      ),
      onPressed: unlocked ? () {
        themeProvider.setTheme(internalName, color, isSolid: true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${context.l10n.solidThemeChanged} $displayLabel'),
            duration: const Duration(seconds: 1),
            backgroundColor: color,
          ),
        );
      } : null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 8),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(displayLabel, style: TextStyle(color: isDarkMode ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
            ),
          ),
          if (!unlocked) ...[
            const SizedBox(width: 8),
            const Icon(Icons.lock, color: Colors.grey, size: 18),
          ] else if (isSelected) ...[
            const SizedBox(width: 8),
            Icon(Icons.check_circle, color: color, size: 18),
          ],
        ],
      ),
    );
  }
}

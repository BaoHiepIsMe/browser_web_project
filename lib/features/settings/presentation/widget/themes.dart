import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/core/services/auto_theme_service.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/features/settings/presentation/screens/theme_custom_screen.dart';

class Themes extends StatefulWidget {
  const Themes({super.key});

  @override
  State<Themes> createState() => _ThemesState();
}

class _ThemesState extends State<Themes> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final themeColor = themeProvider.selectedColor;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = themeProvider.getOptionColor(isDarkMode);
    final iconColor = themeProvider.getIconColor(isDarkMode);
    
    return Consumer<AutoThemeService>(
      builder: (context, autoThemeService, child) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Theme section header
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const ThemeCustomScreen(),
                    ),
                  );
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: backgroundColor,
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
                              Icons.palette_outlined,
                              size: 20,
                              color: iconColor,
                            ),
                          ),
                          Text(
                            context.l10n.themes,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: iconColor,
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Icon(
                          Icons.chevron_right, 
                          color: iconColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              // Description
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Text(
                  context.l10n.themeDescription,
                  style: TextStyle(
                    color: BrowserColors.getSecondaryTextColor(isDarkMode),
                  ),
                ),
              ),

            ],
          ),
        );
      },
    );
  }

  
}

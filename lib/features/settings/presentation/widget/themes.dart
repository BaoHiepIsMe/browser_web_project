import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/core/services/auto_theme_service.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/features/settings/presentation/screens/theme_custom_screen.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';

class Themes extends StatefulWidget {
  const Themes({super.key});

  @override
  State<Themes> createState() => _ThemesState();
}

class _ThemesState extends State<Themes> {
  @override
  Widget build(BuildContext context) {
    // Initialize SizeConfig for responsive sizing
    SizeConfig.init(context);
    
    // Responsive values
    final bottomPadding = SizeConfig.heightPercent(3);
    final buttonHeight = SizeConfig.buttonHeight;
    final borderRadius = SizeConfig.borderRadius;
    final horizontalPadding = SizeConfig.padding;
    final iconSize = SizeConfig.scaledIconSize(20);
    final fontSize = SizeConfig.fontSize('h3');
    final descriptionFontSize = SizeConfig.fontSize('caption');
    final descriptionPadding = SizeConfig.heightPercent(1);
    
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = themeProvider.getOptionColor(isDarkMode);
    final iconColor = themeProvider.getIconColor(isDarkMode);
    
    return Consumer<AutoThemeService>(
      builder: (context, autoThemeService, child) {
        return Padding(
          padding: EdgeInsets.only(bottom: bottomPadding),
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
                  height: buttonHeight,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(borderRadius),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                              child: Icon(
                                Icons.palette_outlined,
                                size: iconSize,
                                color: iconColor,
                              ),
                            ),
                            Expanded(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  context.l10n.themes,
                                  style: TextStyle(
                                    fontSize: fontSize,
                                    fontWeight: FontWeight.w500,
                                    color: iconColor,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: horizontalPadding),
                        child: Icon(
                          Icons.chevron_right, 
                          size: iconSize,
                          color: iconColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              // Description
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: descriptionPadding,
                ),
                child: Text(
                  context.l10n.themeDescription,
                  style: TextStyle(
                    fontSize: descriptionFontSize,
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

import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/browser_colors.dart';
import '../../../../core/providers/language_provider.dart';
import '../../../../core/l10n/localization_extension.dart';
import '../../../../core/responsive/responsive.dart';
import '../screens/language_selection_screen.dart';

class LanguageSettings extends StatelessWidget {
  const LanguageSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    // Initialize SizeConfig for responsive sizing
    SizeConfig.init(context);

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // Responsive values cho iPhone 13 và mọi devices
    final bottomPadding = SizeConfig.heightPercent(3);
    final horizontalPadding = SizeConfig.padding;
    final buttonHeight = SizeConfig.buttonHeight;
    final borderRadius = SizeConfig.borderRadius;
    final iconSize = SizeConfig.scaledIconSize(23);
    final titleFontSize = SizeConfig.fontSize('h3');
    final badgeFontSize = SizeConfig.fontSize('caption');
    final descriptionFontSize = SizeConfig.fontSize('caption');

    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Padding(
          padding: EdgeInsets.only(bottom: bottomPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Language settings button
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const LanguageSelectionScreen(),
                    ),
                  );
                },
                child: Container(
                  height: buttonHeight,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: BrowserColors.getCardColor(isDarkMode),
                    borderRadius: BorderRadius.circular(borderRadius),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: horizontalPadding,
                              ),
                              child: Icon(
                                Icons.language,
                                size: iconSize,
                                color: themeProvider.selectedColor,
                              ),
                            ),
                            Expanded(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  context.l10n.languageSettings,
                                  style: TextStyle(
                                    fontSize: titleFontSize,
                                    color: BrowserColors.getPrimaryTextColor(
                                      isDarkMode,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: horizontalPadding),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Show current language name
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: SizeConfig.widthPercent(2),
                                vertical: SizeConfig.heightPercent(0.5),
                              ),
                              decoration: BoxDecoration(
                                color: themeProvider.selectedColor.withOpacity(
                                  0.1,
                                ),
                                borderRadius: BorderRadius.circular(
                                  SizeConfig.borderRadius * 0.6,
                                ),
                              ),
                              child: Text(
                                languageProvider.currentLanguageName,
                                style: TextStyle(
                                  fontSize: badgeFontSize,
                                  color: themeProvider.selectedColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            SizedBox(width: SizeConfig.widthPercent(2)),
                            Icon(
                              Icons.chevron_right,
                              size: iconSize,
                              color: BrowserColors.getSecondaryTextColor(
                                isDarkMode,
                              ),
                            ),
                          ],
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
                  vertical: SizeConfig.heightPercent(1),
                ),
                child: Text(
                  context.l10n.languageDescription,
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

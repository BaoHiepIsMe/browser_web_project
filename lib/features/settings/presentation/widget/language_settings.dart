import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/browser_colors.dart';
import '../../../../core/providers/language_provider.dart';
import '../../../../core/l10n/localization_extension.dart';
import '../screens/language_selection_screen.dart';

class LanguageSettings extends StatelessWidget {
  const LanguageSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 25),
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
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Icon(
                              Icons.language,
                              size: 23,
                              color: BrowserColors.getAccentColor(isDarkMode),
                            ),
                          ),
                          Text(
                            context.l10n.languageSettings,
                            style: TextStyle(
                              fontSize: 20,
                              
                              color: BrowserColors.getPrimaryTextColor(isDarkMode),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Row(
                          children: [
                            // Show current language name
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: BrowserColors.getAccentColor(isDarkMode).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: BrowserColors.getAccentColor(isDarkMode).withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                languageProvider.currentLanguageName,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: BrowserColors.getAccentColor(isDarkMode),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              Icons.chevron_right,
                              color: BrowserColors.getSecondaryTextColor(isDarkMode),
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
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Text(
                  context.l10n.languageDescription,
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

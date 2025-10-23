import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:browser_web_project/core/providers/language_provider.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: BrowserColors.getScaffoldBackground(isDarkMode),
      appBar: AppBar(
        backgroundColor: BrowserColors.getScaffoldBackground(isDarkMode),
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: BrowserColors.getPrimaryTextColor(isDarkMode),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.l10n.selectLanguage,
          style: TextStyle(
            color: BrowserColors.getPrimaryTextColor(isDarkMode),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Consumer<LanguageProvider>(
        builder: (context, languageProvider, child) {
          return Column(
            children: [
              // Description
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  context.l10n.languageDescription,
                  style: TextStyle(
                    color: BrowserColors.getSecondaryTextColor(isDarkMode),
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              // Current Language Indicator
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: BrowserColors.getCardColor(isDarkMode).withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: BrowserColors.getAccentColor(isDarkMode).withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: BrowserColors.getAccentColor(isDarkMode),
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '${context.l10n.currentLanguage}: ',
                        style: TextStyle(
                          color: BrowserColors.getSecondaryTextColor(isDarkMode),
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        languageProvider.currentLanguageName,
                        style: TextStyle(
                          color: BrowserColors.getPrimaryTextColor(isDarkMode),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 10),
              
              // Language List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: LanguageProvider.supportedLanguages.length,
                  itemBuilder: (context, index) {
                    final languageCode = LanguageProvider.supportedLanguages.keys.elementAt(index);
                    final languageInfo = LanguageProvider.supportedLanguages[languageCode]!;
                    final isSelected = languageProvider.currentLocale.languageCode == languageCode;
                    
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _LanguageTile(
                        languageCode: languageCode,
                        languageName: languageInfo['name']!,
                        nativeName: languageInfo['nativeName']!,
                        isSelected: isSelected,
                        isDarkMode: isDarkMode,
                        onTap: () async {
                          await languageProvider.setLanguage(languageCode);
                          if (context.mounted) {
                            // Show a snackbar to confirm language change
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  languageCode == 'en' 
                                    ? 'Language changed to English'
                                    : 'Đã chuyển sang Tiếng Việt',
                                ),
                                duration: const Duration(seconds: 2),
                                backgroundColor: BrowserColors.getAccentColor(isDarkMode),
                              ),
                            );
                          }
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  final String languageCode;
  final String languageName;
  final String nativeName;
  final bool isSelected;
  final bool isDarkMode;
  final VoidCallback onTap;

  const _LanguageTile({
    required this.languageCode,
    required this.languageName,
    required this.nativeName,
    required this.isSelected,
    required this.isDarkMode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected 
            ? BrowserColors.getAccentColor(isDarkMode).withOpacity(0.15)
            : BrowserColors.getCardColor(isDarkMode),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected 
              ? BrowserColors.getAccentColor(isDarkMode)
              : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            // Language icon with letter
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: isSelected 
                  ? BrowserColors.getAccentColor(isDarkMode).withOpacity(0.2)
                  : BrowserColors.getScaffoldBackground(isDarkMode),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected 
                    ? BrowserColors.getAccentColor(isDarkMode)
                    : BrowserColors.getBorderColor(isDarkMode),
                  width: 1.5,
                ),
              ),
              child: Center(
                child: Text(
                  languageCode.toUpperCase(),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isSelected 
                      ? BrowserColors.getAccentColor(isDarkMode)
                      : BrowserColors.getPrimaryTextColor(isDarkMode),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            
            // Language info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    languageName,
                    style: TextStyle(
                      color: BrowserColors.getPrimaryTextColor(isDarkMode),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    nativeName,
                    style: TextStyle(
                      color: BrowserColors.getSecondaryTextColor(isDarkMode),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            
            // Selection indicator
            if (isSelected)
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: BrowserColors.getAccentColor(isDarkMode),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 18,
                ),
              )
            else
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: BrowserColors.getSecondaryTextColor(isDarkMode),
                    width: 2,
                  ),
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:browser_web_project/core/providers/language_provider.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  String _searchQuery = '';

  List<MapEntry<String, Map<String, String>>> get _filteredLanguages {
    final allLanguages =
        LanguageProvider.supportedLanguages.entries.toList()
          ..sort((a, b) => a.value['name']!.compareTo(b.value['name']!));

    if (_searchQuery.isEmpty) {
      return allLanguages;
    }

    return allLanguages.where((entry) {
      final languageName = entry.value['name']!.toLowerCase();
      final nativeName = entry.value['nativeName']!.toLowerCase();
      final query = _searchQuery.toLowerCase();

      return languageName.contains(query) || nativeName.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: BrowserColors.getCardColor(
                      isDarkMode,
                    ).withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: BrowserColors.getAccentColor(
                        isDarkMode,
                      ).withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: themeProvider.selectedColor,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '${context.l10n.currentLanguage}: ',
                        style: TextStyle(
                          color: BrowserColors.getSecondaryTextColor(
                            isDarkMode,
                          ),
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

              // Search bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search languages...',
                      prefixIcon: Icon(
                        Icons.search,
                        color: BrowserColors.getSecondaryTextColor(isDarkMode),
                      ),
                      suffixIcon:
                          _searchQuery.isNotEmpty
                              ? IconButton(
                                icon: Icon(
                                  Icons.clear,
                                  color: BrowserColors.getSecondaryTextColor(
                                    isDarkMode,
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    _searchQuery = '';
                                  });
                                },
                              )
                              : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: BrowserColors.getBorderColor(isDarkMode),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: BrowserColors.getBorderColor(isDarkMode),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: BrowserColors.getAccentColor(isDarkMode),
                          width: 2,
                        ),
                      ),
                      filled: true,
                      fillColor: BrowserColors.getCardColor(isDarkMode),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                    ),
                    style: TextStyle(
                      color: BrowserColors.getPrimaryTextColor(isDarkMode),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                  ),
                ),
              ),

              // Language List
              Expanded(
                child:
                    _filteredLanguages.isEmpty
                        ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.search_off,
                                size: 64,
                                color: BrowserColors.getSecondaryTextColor(
                                  isDarkMode,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No languages found',
                                style: TextStyle(
                                  color: BrowserColors.getSecondaryTextColor(
                                    isDarkMode,
                                  ),
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Try a different search term',
                                style: TextStyle(
                                  color: BrowserColors.getSecondaryTextColor(
                                    isDarkMode,
                                  ),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        )
                        : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: _filteredLanguages.length,
                          itemBuilder: (context, index) {
                            final entry = _filteredLanguages[index];
                            final languageCode = entry.key;
                            final languageInfo = entry.value;
                            final isSelected =
                                languageProvider.currentLocale.languageCode ==
                                languageCode;

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: AnimatedContainer(
                                duration: Duration(
                                  milliseconds: 300 + (index * 50),
                                ),
                                curve: Curves.easeOutBack,
                                child: _LanguageTile(
                                  languageCode: languageCode,
                                  languageName: languageInfo['name']!,
                                  nativeName: languageInfo['nativeName']!,
                                  flag: languageInfo['flag']!,
                                  isSelected: isSelected,
                                  isDarkMode: isDarkMode,
                                  onTap: () async {
                                    await languageProvider.setLanguage(
                                      languageCode,
                                    );
                                    if (context.mounted) {
                                      // Show a snackbar to confirm language change
                                      String message;
                                      switch (languageCode) {
                                        case 'en':
                                          message =
                                              'Language changed to English';
                                          break;
                                        case 'vi':
                                          message = 'Đã chuyển sang Tiếng Việt';
                                          break;
                                        case 'zh':
                                          message = '已切换至简体中文';
                                          break;
                                        case 'zh_TW':
                                          message = '已切換至繁體中文';
                                          break;
                                        case 'ja':
                                          message = '日本語に変更しました';
                                          break;
                                        case 'ko':
                                          message = '한국어로 변경되었습니다';
                                          break;
                                        default:
                                          message =
                                              'Language changed to ${languageInfo['name']}';
                                      }

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(message),
                                          duration: const Duration(seconds: 2),
                                          backgroundColor:
                                              BrowserColors.getAccentColor(
                                                isDarkMode,
                                              ),
                                        ),
                                      );

                                      // Force rebuild the entire app to apply language changes
                                      // Pop back to settings and let the app rebuild naturally
                                      Navigator.of(context).pop();
                                    }
                                  },
                                ),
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
  final String flag;
  final bool isSelected;
  final bool isDarkMode;
  final VoidCallback onTap;

  const _LanguageTile({
    required this.languageCode,
    required this.languageName,
    required this.nativeName,
    required this.flag,
    required this.isSelected,
    required this.isDarkMode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context);
    return AnimatedScale(
      scale: 1.0,
      duration: const Duration(milliseconds: 100),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color:
                isSelected
                    ? themeProvider.selectedColor.withOpacity(0.15)
                    : BrowserColors.getCardColor(isDarkMode),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color:
                  isSelected ? themeProvider.selectedColor : Colors.transparent,
              width: 2,
            ),
          ),
          child: Row(
            children: [
              // Language flag icon
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color:
                      isSelected
                          ? themeProvider.selectedColor.withOpacity(0.2)
                          : BrowserColors.getScaffoldBackground(isDarkMode),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color:
                        isSelected
                            ? themeProvider.selectedColor
                            : BrowserColors.getBorderColor(isDarkMode),
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: Text(flag, style: const TextStyle(fontSize: 24)),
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
                    color: themeProvider.selectedColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 18),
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
      ),
    );
  }
}

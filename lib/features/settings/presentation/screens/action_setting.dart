import 'package:browser_web_project/features/settings/presentation/widget/delete_all/cubits/cubit_delete.dart';
import 'package:browser_web_project/features/settings/settings.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/services/auto_theme_service.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

void showOptionSetting(BuildContext context) {
showCupertinoModalPopup(
  context: context,
  builder: (BuildContext context) {
    return BlocProvider(
      create: (_) => DeleteAllCubit(),
      child: const _SettingsModal(),
    );
  },
);

}

class _SettingsModal extends StatefulWidget {
  const _SettingsModal();

  @override
  State<_SettingsModal> createState() => _SettingsModalState();
}

class _SettingsModalState extends State<_SettingsModal> {
  ThemeMode? _lastThemeMode;
  
  @override
  void initState() {
    super.initState();
    // Lấy theme mode hiện tại để theo dõi thay đổi
    final autoThemeService = Provider.of<AutoThemeService>(context, listen: false);
    _lastThemeMode = autoThemeService.currentThemeMode;
  }

  

  @override
  Widget build(BuildContext context) {
    return Consumer<AutoThemeService>(
      builder: (context, autoThemeService, child) {
        // Kiểm tra nếu theme mode đã thay đổi
        if (_lastThemeMode != null && _lastThemeMode != autoThemeService.currentThemeMode) {
          // Đặt lại _lastThemeMode và trigger rebuild
          _lastThemeMode = autoThemeService.currentThemeMode;
          debugPrint('🔄 Theme changed, rebuilding settings page');
          
          // Sử dụng post frame callback để đảm bảo rebuild xảy ra sau frame hiện tại
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              setState(() {});
            }
          });
        }

        final theme = Theme.of(context);
        final isDarkMode = theme.brightness == Brightness.dark;
        
        return Material(
          // Để dùng widget Material bên trong
          child: SafeArea(
            child: Container(
              color: BrowserColors.getScaffoldBackground(isDarkMode),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Thanh tiêu đề cố định
                  Container(
                    color: BrowserColors.getScaffoldBackground(isDarkMode),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Stack(
                      children: <Widget>[
                        Center(
                          child: Text(
                            context.l10n.setting,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: BrowserColors.getPrimaryTextColor(isDarkMode),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 10,
                          child: GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Icon(
                              Icons.close, 
                              size: 24,
                              color: BrowserColors.getPrimaryTextColor(isDarkMode),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              child: Column(
                                children: [

                                  // //Update to Pro
                                  // UpgradeToPro(),
                                  // //Our Other Apps
                                  // OurOtherApp(),
                                  //Themes
                                  Themes(),
                                  //App Icon
                                  AppIcon(),
                                  // Home Page - BookMarks - History
                                  Home_Book_History(),
                                  // //Restore Tabs on Start-up
                                  // RestoreTabsTile(),
                                  //Search Engine
                                  SearchEnginer(),
                                  //Request Desktop Website
                                  RequestDesktopWebsite(),
                                  // //Allow Pop-ups
                                  // AllowPopUps(),
                                  //Customize bars and button
                                  CustomBarButton(),
                                  
                                  // //Privacy Settings
                                  // PrivateSettings(),
                                  //Language Settings
                                  LanguageSettings(),
                                  //Delete All Data
                                  DeleteAllData(),
                                  //Share Apps
                                  ShareApp(),
                                  //OtherSettings
                                  OtherSettings(),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/allow_Pop_ups.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/app_icon.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/container_button_function.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/custom_bar_button.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/delete_all_data.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/language_settings.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/other_settings.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/our_other_app.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/private_settings.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/request_desktop_website.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/restore_tabs_tile.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/search_enginer.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/share_app.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/themes.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/widget_select_on_settings.dart/upgrade_to_pro.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void showOptionSetting(BuildContext context) {
  showCupertinoModalPopup(
    context: context,
    builder: (BuildContext context) {
      return Material( // Để dùng widget Material bên trong
        child: SafeArea(
          child:Container(
            color: Colors.grey[200],
            child:  Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Thanh tiêu đề cố định
              Container(
                color: Colors.grey[200],
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Stack(
                  children: <Widget> [
                    Center(child:  Text(
                    "Setting",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                        ),),
                    Positioned(
                      right: 10,
                      child: GestureDetector( 
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.close, size: 24),
                    ),)
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      child: Column(
                        children: [
                          //Update to Pro
                          UpgradeToPro(),
                          //Our Other Apps
                          OurOtherApp(),
                          //Themes
                          Themes(),
                            //App Icon
                           AppIcon(),
                           // Home Page - BookMarks - History
                           Home_Book_History(),
                          //Restore Tabs on Start-up
                           RestoreTabsTile(),
                          //Search Engine
                          SearchEnginer(),
                          //Request Desktop Website
                          RequestDesktopWebsite(),
                          //Allow Pop-ups
                          AllowPopUps(),
                          //Customize bars and button
                          CustomBarButton(),
                          //Privacy Settings
                          PrivateSettings(),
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
                    )
                  ],
                ),
              ),
                ))
            ],
          ),
          )
        ),
      );
    },
  );
}

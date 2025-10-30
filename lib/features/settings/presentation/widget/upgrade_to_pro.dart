import 'package:flutter/material.dart';
import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';

class UpgradeToPro extends StatelessWidget {
  const UpgradeToPro({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Padding(
      padding: EdgeInsets.only(bottom: SizeConfig.padding * 1.56), // 25
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: SizeConfig.buttonHeight * 1.04, // 50
            width: double.infinity,
            decoration: SettingsTheme.getProUpgradeDecoration(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: SizeConfig.padding * 0.625), // 10
                  child: Icon(
                    Icons.lock,
                    size: SizeConfig.scaledIconSize(20),
                    color: AppColors.white,
                  ),
                ),
                Text(
                  "Upgrade to Pro",
                  style: SettingsTheme.getSettingsTitleStyle().copyWith(
                    fontSize: SizeConfig.fontSize('h2'),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.padding * 0.625), // 10
            child: Text(
              "Upgrade to unlock multiple tabs, ad removal and themes.",
              style: SettingsTheme.getSettingsDescriptionStyle().copyWith(
                fontSize: SizeConfig.fontSize('caption'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

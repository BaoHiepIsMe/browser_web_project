import 'package:flutter/material.dart';
import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';

class UpgradeToPro extends StatelessWidget {
  const UpgradeToPro({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 50,
            width: double.infinity,
            decoration: SettingsTheme.getProUpgradeDecoration(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Icon(
                    Icons.lock,
                    size: AppConstants.iconSize20,
                    color: AppColors.white,
                  ),
                ),
                Text(
                  "Upgrade to Pro",
                  style: SettingsTheme.getSettingsTitleStyle(),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              "Upgrade to unlock multiple tabs, ad removal and themes.",
              style: SettingsTheme.getSettingsDescriptionStyle(),
            ),
          ),
        ],
      ),
    );
  }
}

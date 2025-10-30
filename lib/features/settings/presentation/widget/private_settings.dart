import 'package:flutter/material.dart';
import '../../../../core/theme/browser_colors.dart';
import '../../../../core/responsive/responsive.dart';

class PrivateSettings extends StatelessWidget {
  const PrivateSettings({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // ✅ Initialize responsive
    
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Padding(
      padding: EdgeInsets.only(bottom: SizeConfig.padding * 1.88), // ✅ Responsive padding (30dp equivalent)
      child: Container(
        height: SizeConfig.buttonHeight * 1.04, // ✅ Responsive height (50dp equivalent)
        width: double.infinity,
        decoration: BoxDecoration(
          color: BrowserColors.getCardColor(isDarkMode),
          borderRadius: BorderRadius.circular(SizeConfig.borderRadius * 0.83), // ✅ Responsive border radius (10dp equivalent)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: SizeConfig.padding * 0.625), // ✅ Responsive padding (10dp equivalent)
                    child: Icon(
                      Icons.privacy_tip_outlined,
                      size: SizeConfig.scaledIconSize(23), // ✅ Responsive icon size
                      color: BrowserColors.getAccentColor(isDarkMode),
                    ),
                  ),
                  Text(
                    "Private Settings",
                    style: TextStyle(
                      fontSize: SizeConfig.fontSize('h2'), // ✅ Responsive font size
                      color: BrowserColors.getPrimaryTextColor(isDarkMode),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(right: SizeConfig.padding * 0.625), // ✅ Responsive padding
              child: Icon(
                Icons.chevron_right, 
                color: BrowserColors.getSecondaryTextColor(isDarkMode),
                size: SizeConfig.scaledIconSize(24), // ✅ Responsive icon size
              ),
            ),
          ],
        ),
      ),
    );
  }
}

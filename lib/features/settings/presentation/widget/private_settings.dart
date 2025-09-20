import 'package:flutter/material.dart';
import '../../../../core/theme/browser_colors.dart';

class PrivateSettings extends StatelessWidget {
  const PrivateSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Padding(
      padding: EdgeInsets.only(bottom: 30),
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
            Container(
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Icon(
                      Icons.privacy_tip_outlined,
                      size: 23,
                      color: BrowserColors.getAccentColor(isDarkMode),
                    ),
                  ),
                  Text(
                    "Private Settings",
                    style: TextStyle(fontSize: 20, color: BrowserColors.getPrimaryTextColor(isDarkMode)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(right: 10),
              child: Icon(Icons.chevron_right, color: BrowserColors.getSecondaryTextColor(isDarkMode)),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';

class OtherSettings extends StatelessWidget {
  const OtherSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Padding(
      padding: EdgeInsets.only(bottom: 25),
      child: Container(
        decoration: BoxDecoration(
          color: BrowserColors.getCardColor(isDarkMode),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: BrowserColors.getBorderColor(isDarkMode),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            //Version
            SizedBox(
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 17),
                          child: Icon(
                            Icons.gavel_rounded,
                            size: 20,
                            color: BrowserColors.getAccentColor(isDarkMode),
                          ),
                        ),
                        Text(
                          "Version",
                          style: TextStyle(
                            fontSize: 20, 
                            color: BrowserColors.getAccentColor(isDarkMode),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 20),
                    child: Text(
                      "3.2 (18)",
                      style: TextStyle(
                        color: BrowserColors.getSecondaryTextColor(isDarkMode),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(
              height: 1, 
              indent: 56,
              color: BrowserColors.getBorderColor(isDarkMode),
            ),

            //Support Code
            SizedBox(
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 17),
                          child: Icon(
                            Icons.qr_code,
                            size: 20,
                            color: BrowserColors.getAccentColor(isDarkMode),
                          ),
                        ),
                        Text(
                          "Suppore Code",
                          style: TextStyle(
                            fontSize: 20, 
                            color: BrowserColors.getAccentColor(isDarkMode),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 20),
                    child: Text(
                      "a7f0bccb",
                      style: TextStyle(
                        color: BrowserColors.getSecondaryTextColor(isDarkMode),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

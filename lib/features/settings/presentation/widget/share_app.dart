import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';

class ShareApp extends StatelessWidget {
  const ShareApp({super.key});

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
            //Share this App
            GestureDetector(
              onTap: () {},
              child: SizedBox(
                height: 50,
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 17),
                      child: Icon(
                        Icons.ios_share_outlined,
                        size: 20,
                        color: BrowserColors.getAccentColor(isDarkMode),
                      ),
                    ),
                    Text(
                      "Share this App",
                      style: TextStyle(
                        fontSize: 20, 
                        color: BrowserColors.getAccentColor(isDarkMode),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Divider(
              height: 1, 
              indent: 56,
              color: BrowserColors.getBorderColor(isDarkMode),
            ),
            GestureDetector(
              onTap: () {},
              child: SizedBox(
                height: 50,
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 17),
                      child: Icon(
                        Icons.star_border_outlined,
                        size: 20,
                        color: BrowserColors.getAccentColor(isDarkMode),
                      ),
                    ),
                    Text(
                      "Rate this App",
                      style: TextStyle(
                        fontSize: 20, 
                        color: BrowserColors.getAccentColor(isDarkMode),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Divider(
              height: 1, 
              indent: 56,
              color: BrowserColors.getBorderColor(isDarkMode),
            ),
            GestureDetector(
              onTap: () {},
              child: SizedBox(
                height: 50,
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 17),
                      child: Icon(
                        Icons.email_outlined,
                        size: 20,
                        color: BrowserColors.getAccentColor(isDarkMode),
                      ),
                    ),
                    Text(
                      "Send Feedback",
                      style: TextStyle(
                        fontSize: 20, 
                        color: BrowserColors.getAccentColor(isDarkMode),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Divider(
              height: 1, 
              indent: 56,
              color: BrowserColors.getBorderColor(isDarkMode),
            ),
            GestureDetector(
              onTap: () {},
              child: SizedBox(
                height: 50,
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 17),
                      child: Image.asset(
                        "images/twitter.png",
                        height: 24,
                        width: 24,
                      ),
                    ),
                    Text(
                      "Find Us on Twitter",
                      style: TextStyle(
                        fontSize: 20, 
                        color: BrowserColors.getAccentColor(isDarkMode),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Divider(
              height: 1, 
              indent: 56,
              color: BrowserColors.getBorderColor(isDarkMode),
            ),
            GestureDetector(
              onTap: () {},
              child: SizedBox(
                height: 50,
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 17),
                      child: Image.asset(
                        "images/reddit.png",
                        height: 24,
                        width: 24,
                      ),
                    ),
                    Text(
                      "Join the Subreddit",
                      style: TextStyle(
                        fontSize: 20, 
                        color: BrowserColors.getAccentColor(isDarkMode),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

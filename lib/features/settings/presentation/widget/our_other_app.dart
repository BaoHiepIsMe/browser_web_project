import 'package:flutter/material.dart';
import '../../../../core/theme/browser_colors.dart';
import '../../../../core/responsive/responsive.dart';

class OurOtherApp extends StatelessWidget {
  const OurOtherApp({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Padding(
      padding: EdgeInsets.only(bottom: SizeConfig.padding * 1.88), // 30
      child: Container(
        height: SizeConfig.buttonHeight * 1.04, // 50
        width: double.infinity,
        decoration: BoxDecoration(
          color: BrowserColors.getCardColor(isDarkMode),
          borderRadius: BorderRadius.circular(SizeConfig.borderRadius * 0.83), // 10
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: SizeConfig.padding * 0.625), // 10
                  child: Icon(Icons.star, size: SizeConfig.scaledIconSize(20), color: Colors.red),
                ),
                Text(
                  "Our Other Apps",
                  style: TextStyle(fontSize: SizeConfig.fontSize('h2'), color: Colors.red), // 20
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(right: SizeConfig.padding * 0.625), // 10
              child: Icon(Icons.chevron_right, 
                size: SizeConfig.scaledIconSize(24),
                color: BrowserColors.getSecondaryTextColor(isDarkMode)),
            ),
          ],
        ),
      ),
    );
  }
}

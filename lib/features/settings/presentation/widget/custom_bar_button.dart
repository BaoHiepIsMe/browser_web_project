import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/features/settings/presentation/screens/custom_button_bar_screen.dart';
import 'package:provider/provider.dart';

class CustomBarButton extends StatelessWidget {
  const CustomBarButton({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    
    return Padding(
      padding: EdgeInsets.only(bottom: 30),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CustomButtonBarScreen(),
            ),
          );
        },
        child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          color: BrowserColors.getCardColor(isDarkMode),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: BrowserColors.getBorderColor(isDarkMode),
            width: 1,
          ),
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
                      Icons.ballot_rounded,
                      size: 23,
                      color: iconColor,
                    ),
                  ),
                  Text(
                    context.l10n.customBarButton,
                    style: TextStyle(
                      fontSize: 20, 
                      color: BrowserColors.getPrimaryTextColor(isDarkMode),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(right: 10),
              child: Icon(
                Icons.chevron_right, 
                color: BrowserColors.getSecondaryTextColor(isDarkMode),
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }
}

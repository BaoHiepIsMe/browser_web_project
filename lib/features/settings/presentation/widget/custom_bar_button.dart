import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/features/settings/presentation/screens/custom_button_bar_screen.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:provider/provider.dart';

class CustomBarButton extends StatelessWidget {
  const CustomBarButton({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize SizeConfig for responsive sizing
    SizeConfig.init(context);

    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.selectedColor;

    // Responsive values cho Android & iOS
    final bottomPadding = SizeConfig.heightPercent(3.5);
    final horizontalPadding = SizeConfig.padding;
    final buttonHeight = SizeConfig.buttonHeight;
    final borderRadius = SizeConfig.borderRadius;
    final iconSize = SizeConfig.scaledIconSize(23);
    final fontSize = SizeConfig.fontSize('h3');

    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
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
          height: buttonHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            color: BrowserColors.getCardColor(isDarkMode),
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: BrowserColors.getBorderColor(isDarkMode),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: Icon(
                        Icons.ballot_rounded,
                        size: iconSize,
                        color: iconColor,
                      ),
                    ),
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          context.l10n.customBarButton,
                          style: TextStyle(
                            fontSize: fontSize,
                            color: BrowserColors.getPrimaryTextColor(
                              isDarkMode,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: horizontalPadding),
                child: Icon(
                  Icons.chevron_right,
                  size: iconSize,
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

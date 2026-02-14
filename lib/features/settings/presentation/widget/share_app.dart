import 'dart:io' show Platform;

import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class ShareApp extends StatelessWidget {
  const ShareApp({super.key});

  // Share app function
  void _shareApp(BuildContext context) {
    Share.share(
      'Check out this amazing browser app! Download it now from the Play Store.',
      subject: 'VKU Desktop Browser',
    );
  }

  // Rate app function (opens Play Store or App Store)
  Future<void> _rateApp(BuildContext context) async {
    // Replace with your actual app package name or app store ID
    const String androidPackageName = 'com.thienanstudio.web_browser';
    const String iosAppId = '6758745680';

    final Uri uri;

    if (Platform.isIOS) {
      uri = Uri.parse('https://apps.apple.com/app/id$iosAppId');
    } else {
      uri = Uri.parse(
        'https://play.google.com/store/apps/details?id=$androidPackageName',
      );
    }

    try {
      final bool launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.couldNotOpenAppStore),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${context.l10n.error}: ${e.toString()}'),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  // Send feedback function (opens email)
  Future<void> _sendFeedback(BuildContext context) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'duongdinh3067@gmail.com', // Replace with your actual email
      query:
          'subject=VKU Browser Feedback&body=Please share your feedback here...',
    );

    try {
      final bool launched = await launchUrl(
        emailUri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.noEmailApp),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${context.l10n.couldNotOpenEmail}: ${e.toString()}'),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  // Open Twitter function
  Future<void> _openTwitter(BuildContext context) async {
    final Uri twitterUri = Uri.parse(
      'https://x.com/iawindd?s=21',
    ); // Replace with your Twitter handle

    try {
      final bool launched = await launchUrl(
        twitterUri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.couldNotOpenTwitter),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${context.l10n.error}: ${e.toString()}'),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  // Open Reddit function
  Future<void> _openReddit(BuildContext context) async {
    final Uri redditUri = Uri.parse(
      'https://www.reddit.com/u/WinD-0603/s/aFntcleMug',
    ); // Replace with your subreddit

    try {
      final bool launched = await launchUrl(
        redditUri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.couldNotOpenReddit),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${context.l10n.error}: ${e.toString()}'),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Initialize SizeConfig for responsive sizing
    SizeConfig.init(context);

    // Responsive values
    final bottomPadding = SizeConfig.heightPercent(3);
    final borderRadius = SizeConfig.borderRadius;
    final itemHeight = SizeConfig.buttonHeight;
    final horizontalPadding = SizeConfig.widthPercent(4.3);
    final iconSize = SizeConfig.scaledIconSize(20);
    final imageSize = SizeConfig.scaledIconSize(24);
    final fontSize = SizeConfig.fontSize('h3');
    final dividerIndent = SizeConfig.widthPercent(14);

    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.selectedColor;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: Container(
        decoration: BoxDecoration(
          color: BrowserColors.getCardColor(isDarkMode),
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            color: BrowserColors.getBorderColor(isDarkMode),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            //Share this App
            GestureDetector(
              onTap: () => _shareApp(context),
              child: SizedBox(
                height: itemHeight,
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: Icon(
                        Icons.ios_share_outlined,
                        size: iconSize,
                        color: iconColor,
                      ),
                    ),
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          context.l10n.shareThisApp,
                          style: TextStyle(
                            fontSize: fontSize,
                            color: iconColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Divider(
              height: 1,
              indent: dividerIndent,
              color: BrowserColors.getBorderColor(isDarkMode),
            ),
            GestureDetector(
              onTap: () => _rateApp(context),
              child: SizedBox(
                height: itemHeight,
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: Icon(
                        Icons.star_border_outlined,
                        size: iconSize,
                        color: iconColor,
                      ),
                    ),
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          context.l10n.rateThisApp,
                          style: TextStyle(
                            fontSize: fontSize,
                            color: iconColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Divider(
              height: 1,
              indent: dividerIndent,
              color: BrowserColors.getBorderColor(isDarkMode),
            ),
            GestureDetector(
              onTap: () => _sendFeedback(context),
              child: SizedBox(
                height: itemHeight,
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: Icon(
                        Icons.email_outlined,
                        size: iconSize,
                        color: iconColor,
                      ),
                    ),
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          context.l10n.sendFeedback,
                          style: TextStyle(
                            fontSize: fontSize,
                            color: iconColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Divider(
              height: 1,
              indent: dividerIndent,
              color: BrowserColors.getBorderColor(isDarkMode),
            ),
            GestureDetector(
              onTap: () => _openTwitter(context),
              child: SizedBox(
                height: itemHeight,
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: Image.asset(
                        "images/twitter.png",
                        height: imageSize,
                        width: imageSize,
                      ),
                    ),
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          context.l10n.findUsOnTwitter,
                          style: TextStyle(
                            fontSize: fontSize,
                            color: iconColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Divider(
              height: 1,
              indent: dividerIndent,
              color: BrowserColors.getBorderColor(isDarkMode),
            ),
            GestureDetector(
              onTap: () => _openReddit(context),
              child: SizedBox(
                height: itemHeight,
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: Image.asset(
                        "images/reddit.png",
                        height: imageSize,
                        width: imageSize,
                      ),
                    ),
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          context.l10n.findUsOnReddit,
                          style: TextStyle(
                            fontSize: fontSize,
                            color: iconColor,
                          ),
                        ),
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

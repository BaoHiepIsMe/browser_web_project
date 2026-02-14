import 'dart:io';

import 'package:flutter/material.dart';
import 'package:rate_my_app/rate_my_app.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RateAppController {
  final BuildContext context;
  RateMyApp? rateMyApp;

  final playStoreId = "com.thienanstudio.web_browser"; 
  final appStoreId = "6758745680"; 

  static const String _appOpenCountKey = 'app_open_count';
  static const String _hasRatedKey = 'has_rated';

  RateAppController(this.context) {
    rateMyApp = RateMyApp(
      googlePlayIdentifier: playStoreId,
      appStoreIdentifier: appStoreId,
      minDays: 0,
      minLaunches: 0,
      remindDays: 0,
      remindLaunches: 0,
    );
  }

  Future<void> initRateApp() async {
    await rateMyApp!.init();
  }

  /// Tăng số lần mở app và trả về true nếu đây là lần mở thứ 2
  /// và user chưa từng rate.
  static Future<bool> shouldShowRating() async {
    final prefs = await SharedPreferences.getInstance();

    final bool hasRated = prefs.getBool(_hasRatedKey) ?? false;
    if (hasRated) return false;

    int openCount = prefs.getInt(_appOpenCountKey) ?? 0;
    openCount++;
    await prefs.setInt(_appOpenCountKey, openCount);

    debugPrint('📊 [RateApp] App open count: $openCount');

    return openCount == 2;
  }

  /// Đánh dấu user đã rate rồi, không hiện lại nữa.
  static Future<void> markAsRated() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hasRatedKey, true);
  }

  Future<void> showRateDialog() async {
    await rateMyApp!.init();

    if (!context.mounted) return;

    if (Platform.isAndroid) {
      rateMyApp!.showStarRateDialog(
        context,
        title: 'Rate this app',
        message:
            'You like this app? Then take a little bit of your time to leave a rating:',
        ignoreNativeDialog:
            Platform.isAndroid,
        dialogStyle: DialogStyle(
          dialogShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          titleStyle: Theme.of(context).textTheme.titleLarge,
          messageStyle: Theme.of(context).textTheme.bodyMedium,
        ),
        actionsBuilder:
            (ctx, stars) => [
              TextButton(
                onPressed: () async {
                  stars = stars ?? 0;

                  if (stars! < 4) {
                    Navigator.pop(ctx);
                    await rateMyApp!.callEvent(
                      RateMyAppEventType.laterButtonPressed,
                    );
                  } else {
                    Navigator.pop(ctx);
                    await rateMyApp!.callEvent(
                      RateMyAppEventType.rateButtonPressed,
                    );
                    rateMyApp!.launchStore();
                  }
                },
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(ctx).colorScheme.primary,
                ),
                child: const Text('OK'),
              ),
            ],
      );

      return;
    } else {
      final navigatorContext =
          Navigator.of(context, rootNavigator: true).context;
      rateMyApp!.showStarRateDialog(
        navigatorContext,
        title: 'Rate this app',
        message:
            'You like this app? Then take a little bit of your time to leave a rating:',
        actionsBuilder:
            (context, stars) => [
              TextButton(
                onPressed: () async {
                  stars = stars ?? 0;

                  if (stars! < 4) {
                    Navigator.pop(context);
                    await rateMyApp!.callEvent(
                      RateMyAppEventType.laterButtonPressed,
                    );
                  } else {
                    Navigator.pop<RateMyAppDialogButton>(
                      context,
                      RateMyAppDialogButton.rate,
                    );
                    await rateMyApp!.callEvent(
                      RateMyAppEventType.rateButtonPressed,
                    );

                    if ((await rateMyApp!.isNativeReviewDialogSupported) ??
                        false) {
                      await rateMyApp!.launchNativeReviewDialog();
                    } else {
                      rateMyApp!.launchStore();
                    }
                  }
                },
                child: const Text('OK', style: TextStyle(color: Colors.white)),
              ),
            ],
        ignoreNativeDialog: Platform.isAndroid,
        dialogStyle: const DialogStyle(
          titleAlign: TextAlign.center,
          messageAlign: TextAlign.center,
          messagePadding: EdgeInsets.only(bottom: 20),
        ),
        starRatingOptions: const StarRatingOptions(),
        onDismissed: () async {
          try {
            await rateMyApp!.callEvent(RateMyAppEventType.laterButtonPressed);
          } catch (e) {
            debugPrint('Error calling laterButtonPressed: $e');
          }
        },
      );
    }
  }
}

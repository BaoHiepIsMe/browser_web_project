import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

/// App-wide style constants including colors, fonts, and text styles
/// This file contains all style-related constants used throughout the application
class AppStyles {
  // Private constructor to prevent instantiation
  AppStyles._();

  // ========== FONT FAMILY ==========
  static const String fontFamily = 'Roboto';

  // ========== FONT SIZES ==========
  static const double fontSize10 = 10.0;
  static const double fontSize12 = 12.0;
  static const double fontSize14 = 14.0;
  static const double fontSize16 = 16.0;
  static const double fontSize18 = 18.0;
  static const double fontSize20 = 20.0;
  static const double fontSize22 = 22.0;
  static const double fontSize24 = 24.0;
  static const double fontSize28 = 28.0;
  static const double fontSize32 = 32.0;

  // ========== FONT WEIGHTS ==========
  static const FontWeight fontWeightLight = FontWeight.w300;
  static const FontWeight fontWeightRegular = FontWeight.w400;
  static const FontWeight fontWeightMedium = FontWeight.w500;
  static const FontWeight fontWeightSemiBold = FontWeight.w600;
  static const FontWeight fontWeightBold = FontWeight.w700;

  // ========== LINE HEIGHTS ==========
  static const double lineHeightTitle = 1.2;
  static const double lineHeightBody = 1.4;
  static const double lineHeightCompact = 1.0;

  // ========== LETTER SPACING ==========
  static const double letterSpacingNormal = 0.0;
  static const double letterSpacingWide = 0.5;
  static const double letterSpacingExtraWide = 1.0;
}

/// Color constants used throughout the application
/// Organized by usage and semantic meaning
class AppColors {
  // Private constructor to prevent instantiation
  AppColors._();

  // ========== PRIMARY COLORS ==========
  static const Color primary = Color(0xFF007AFF); // iOS Blue
  static const Color primaryLight = Color(0xFF5AC8FA);
  static const Color primaryDark = Color(0xFF0051D5);

  // ========== SECONDARY COLORS ==========
  static const Color secondary = Color(0xFF5856D6); // iOS Purple
  static const Color secondaryLight = Color(0xFF8B89F3);
  static const Color secondaryDark = Color(0xFF3634A3);

  // ========== BROWSER SPECIFIC COLORS ==========
  // Based on existing project colors
  static const Color browserBackground = Color(
    0xFFF2F1F7,
  ); // Color.fromRGBO(242, 241, 247, 1)
  static const Color searchBarBackground = Color(
    0xFFE6E5E9,
  ); // Color.fromRGBO(230, 229, 233, 1)
  static const Color activeBlue = CupertinoColors.activeBlue;
  static const Color activeOrange = CupertinoColors.activeOrange;
  static const Color activeGreen = CupertinoColors.activeGreen;
  static const Color activeRed = CupertinoColors.systemRed;
  static const Color activePurple = CupertinoColors.systemPurple;
  static const Color activeTeal = CupertinoColors.systemTeal;
  static const Color activeIndigo = CupertinoColors.systemIndigo;
  static const Color activeYellow = CupertinoColors.systemYellow;


  // ========== SURFACE COLORS ==========
  static const Color background = Color(0xFFFFFFFF);
  static const Color backgroundDark = Color(0xFF1C1C1E);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF2C2C2E);
  static const Color surfaceVariant = Color(0xFFF2F2F7);

  // ========== TEXT COLORS ==========
  static const Color textPrimary = Color(0xFF000000);
  static const Color textSecondary = Color(0xFF6C6C70);
  static const Color textTertiary = Color(0xFF8E8E93);
  static const Color textDisabled = Color(0xFFC7C7CC);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFF8E8E93);

  // ========== STATUS COLORS ==========
  static const Color success = Color(0xFF34C759);
  static const Color successLight = Color(0xFF66D782);
  static const Color successDark = Color(0xFF248A3D);

  static const Color warning = Color(0xFFFF9500);
  static const Color warningLight = Color(0xFFFFB143);
  static const Color warningDark = Color(0xFFCC7700);

  static const Color error = Color(0xFFFF3B30);
  static const Color errorLight = Color(0xFFFF6B61);
  static const Color errorDark = Color(0xFFD70015);

  static const Color info = Color(0xFF007AFF);
  static const Color infoLight = Color(0xFF5AC8FA);
  static const Color infoDark = Color(0xFF0051D5);

  // ========== NEUTRAL COLORS ==========
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;

  // ========== GREY SCALE ==========
  static const Color grey50 = Color(0xFFFAFAFA);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey700 = Color(0xFF616161);
  static const Color grey800 = Color(0xFF424242);
  static const Color grey900 = Color(0xFF212121);

  // ========== BLUE VARIANTS (commonly used in project) ==========
  static const Color blue = Color(0xFF2196F3);
  static const Color blueAccent = Color(0xFF448AFF);
  static const Color lightBlue = Color(0xFF03A9F4);
  static const Color lightBlue100 = Color(0xFFB3E5FC);

  // ========== ADDITIONAL PROJECT COLORS ==========
  static const Color orange = Colors.orange;
  static const Color red = Colors.red;
  static const Color green = Colors.green;
  static const Color purple = Colors.purple;

  // ========== BORDER COLORS ==========
  static const Color border = Color(0xFFE0E0E0);
  static const Color borderDark = Color(0xFF48484A);
  static const Color borderFocus = Color(0xFF007AFF);
  static const Color borderError = Color(0xFFFF3B30);
  static const Color borderSuccess = Color(0xFF34C759);

  // ========== SHADOW COLORS ==========
  static const Color shadow = Color(0x1A000000);
  static const Color shadowDark = Color(0x3D000000);

  // ========== OVERLAY COLORS ==========
  static const Color overlay = Color(0x80000000);
  static const Color overlayLight = Color(0x40000000);

  // ========== GRADIENT COLORS ==========
  static const List<Color> primaryGradient = [
    Color(0xFF007AFF),
    Color(0xFF5AC8FA),
  ];

  static const List<Color> secondaryGradient = [
    Color(0xFF5856D6),
    Color(0xFF8B89F3),
  ];

  static const List<Color> successGradient = [
    Color(0xFF34C759),
    Color(0xFF66D782),
  ];

  static const List<Color> warningGradient = [
    Color(0xFFFF9500),
    Color(0xFFFFB143),
  ];

  static const List<Color> errorGradient = [
    Color(0xFFFF3B30),
    Color(0xFFFF6B61),
  ];
}

/// Pre-defined text styles for common use cases
/// These styles combine font size, weight, color, and other properties
class AppTextStyles {
  // Private constructor to prevent instantiation
  AppTextStyles._();

  // ========== HEADLINE STYLES ==========
  static const TextStyle headline1 = TextStyle(
    fontSize: AppStyles.fontSize32,
    fontWeight: AppStyles.fontWeightBold,
    color: AppColors.textPrimary,
    height: AppStyles.lineHeightTitle,
  );

  static const TextStyle headline2 = TextStyle(
    fontSize: AppStyles.fontSize28,
    fontWeight: AppStyles.fontWeightBold,
    color: AppColors.textPrimary,
    height: AppStyles.lineHeightTitle,
  );

  static const TextStyle headline3 = TextStyle(
    fontSize: AppStyles.fontSize24,
    fontWeight: AppStyles.fontWeightSemiBold,
    color: AppColors.textPrimary,
    height: AppStyles.lineHeightTitle,
  );

  static const TextStyle headline4 = TextStyle(
    fontSize: AppStyles.fontSize22,
    fontWeight: AppStyles.fontWeightSemiBold,
    color: AppColors.textPrimary,
    height: AppStyles.lineHeightTitle,
  );

  static const TextStyle headline5 = TextStyle(
    fontSize: AppStyles.fontSize20,
    fontWeight: AppStyles.fontWeightMedium,
    color: AppColors.textPrimary,
    height: AppStyles.lineHeightBody,
  );

  static const TextStyle headline6 = TextStyle(
    fontSize: AppStyles.fontSize18,
    fontWeight: AppStyles.fontWeightMedium,
    color: AppColors.textPrimary,
    height: AppStyles.lineHeightBody,
  );

  // ========== BODY TEXT STYLES ==========
  static const TextStyle bodyLarge = TextStyle(
    fontSize: AppStyles.fontSize16,
    fontWeight: AppStyles.fontWeightRegular,
    color: AppColors.textPrimary,
    height: AppStyles.lineHeightBody,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: AppStyles.fontSize14,
    fontWeight: AppStyles.fontWeightRegular,
    color: AppColors.textPrimary,
    height: AppStyles.lineHeightBody,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: AppStyles.fontSize12,
    fontWeight: AppStyles.fontWeightRegular,
    color: AppColors.textSecondary,
    height: AppStyles.lineHeightBody,
  );

  // ========== CAPTION AND LABEL STYLES ==========
  static const TextStyle caption = TextStyle(
    fontSize: AppStyles.fontSize12,
    fontWeight: AppStyles.fontWeightRegular,
    color: AppColors.textTertiary,
    height: AppStyles.lineHeightBody,
  );

  static const TextStyle overline = TextStyle(
    fontSize: AppStyles.fontSize10,
    fontWeight: AppStyles.fontWeightMedium,
    color: AppColors.textTertiary,
    height: AppStyles.lineHeightCompact,
    letterSpacing: AppStyles.letterSpacingWide,
  );

  // ========== BUTTON TEXT STYLES ==========
  static const TextStyle buttonLarge = TextStyle(
    fontSize: AppStyles.fontSize16,
    fontWeight: AppStyles.fontWeightMedium,
    color: AppColors.textOnPrimary,
    height: AppStyles.lineHeightCompact,
  );

  static const TextStyle buttonMedium = TextStyle(
    fontSize: AppStyles.fontSize14,
    fontWeight: AppStyles.fontWeightMedium,
    color: AppColors.textOnPrimary,
    height: AppStyles.lineHeightCompact,
  );

  static const TextStyle buttonSmall = TextStyle(
    fontSize: AppStyles.fontSize12,
    fontWeight: AppStyles.fontWeightMedium,
    color: AppColors.textOnPrimary,
    height: AppStyles.lineHeightCompact,
  );

  // ========== LINK STYLES ==========
  static const TextStyle link = TextStyle(
    fontSize: AppStyles.fontSize16,
    fontWeight: AppStyles.fontWeightRegular,
    color: AppColors.primary,
    height: AppStyles.lineHeightBody,
    decoration: TextDecoration.underline,
  );

  static const TextStyle linkSmall = TextStyle(
    fontSize: AppStyles.fontSize14,
    fontWeight: AppStyles.fontWeightRegular,
    color: AppColors.primary,
    height: AppStyles.lineHeightBody,
    decoration: TextDecoration.underline,
  );

  // ========== INPUT STYLES ==========
  static const TextStyle inputText = TextStyle(
    fontSize: AppStyles.fontSize16,
    fontWeight: AppStyles.fontWeightRegular,
    color: AppColors.textPrimary,
    height: AppStyles.lineHeightBody,
  );

  static const TextStyle inputHint = TextStyle(
    fontSize: AppStyles.fontSize16,
    fontWeight: AppStyles.fontWeightRegular,
    color: AppColors.textTertiary,
    height: AppStyles.lineHeightBody,
  );

  static const TextStyle inputLabel = TextStyle(
    fontSize: AppStyles.fontSize14,
    fontWeight: AppStyles.fontWeightMedium,
    color: AppColors.textSecondary,
    height: AppStyles.lineHeightBody,
  );

  // ========== ERROR STYLES ==========
  static const TextStyle error = TextStyle(
    fontSize: AppStyles.fontSize14,
    fontWeight: AppStyles.fontWeightRegular,
    color: AppColors.error,
    height: AppStyles.lineHeightBody,
  );

  static const TextStyle errorSmall = TextStyle(
    fontSize: AppStyles.fontSize12,
    fontWeight: AppStyles.fontWeightRegular,
    color: AppColors.error,
    height: AppStyles.lineHeightBody,
  );

  // ========== SUCCESS STYLES ==========
  static const TextStyle success = TextStyle(
    fontSize: AppStyles.fontSize14,
    fontWeight: AppStyles.fontWeightRegular,
    color: AppColors.success,
    height: AppStyles.lineHeightBody,
  );

  // ========== WARNING STYLES ==========
  static const TextStyle warning = TextStyle(
    fontSize: AppStyles.fontSize14,
    fontWeight: AppStyles.fontWeightRegular,
    color: AppColors.warning,
    height: AppStyles.lineHeightBody,
  );
}

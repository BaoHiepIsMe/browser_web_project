import 'package:flutter/material.dart';
import 'app_styles.dart';
import 'app_constants.dart';

/// Main theme configuration file containing ThemeData, TextTheme, and ColorScheme
/// This file provides the core theme structure for the entire application
class AppTheme {
  // Private constructor to prevent instantiation
  AppTheme._();

  /// Light theme configuration
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      fontFamily: AppStyles.fontFamily,

      // Color Scheme
      colorScheme: _lightColorScheme,

      // Text Theme
      textTheme: _buildTextTheme(AppColors.textPrimary),

      // App Bar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: AppConstants.elevation2,
        shadowColor: AppColors.shadow,
        titleTextStyle: TextStyle(
          fontSize: AppStyles.fontSize20,
          fontWeight: AppStyles.fontWeightSemiBold,
          color: AppColors.textPrimary,
        ),
        toolbarHeight: AppConstants.appBarHeight,
      ),

      // Scaffold Background
      scaffoldBackgroundColor: AppColors.background,

      // Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textOnPrimary,
          elevation: AppConstants.elevation2,
          padding: EdgeInsets.symmetric(
            horizontal: AppConstants.spacing16,
            vertical: AppConstants.spacing12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          ),
          textStyle: TextStyle(
            fontSize: AppStyles.fontSize16,
            fontWeight: AppStyles.fontWeightMedium,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          padding: EdgeInsets.symmetric(
            horizontal: AppConstants.spacing16,
            vertical: AppConstants.spacing8,
          ),
          textStyle: TextStyle(
            fontSize: AppStyles.fontSize16,
            fontWeight: AppStyles.fontWeightMedium,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: BorderSide(color: AppColors.border),
          padding: EdgeInsets.symmetric(
            horizontal: AppConstants.spacing16,
            vertical: AppConstants.spacing12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          ),
          textStyle: TextStyle(
            fontSize: AppStyles.fontSize16,
            fontWeight: AppStyles.fontWeightMedium,
          ),
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          borderSide: BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          borderSide: BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          borderSide: BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          borderSide: BorderSide(color: AppColors.error),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppConstants.spacing16,
          vertical: AppConstants.spacing12,
        ),
        hintStyle: TextStyle(
          color: AppColors.textTertiary,
          fontSize: AppStyles.fontSize16,
        ),
        labelStyle: TextStyle(
          color: AppColors.textSecondary,
          fontSize: AppStyles.fontSize16,
        ),
      ),

      // Card Theme
      // cardTheme: CardTheme(
      //   color: AppColors.surface,
      //   elevation: AppConstants.elevation1,
      //   shadowColor: AppColors.shadow,
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      //   ),
      //   margin: EdgeInsets.all(AppConstants.spacing8),
      // ),

      // Floating Action Button Theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
        elevation: AppConstants.elevation4,
        shape: const CircleBorder(),
      ),

      // Dialog Theme
      // dialogTheme: DialogTheme(
      //   backgroundColor: AppColors.surface,
      //   elevation: AppConstants.elevation8,
      //   shadowColor: AppColors.shadow,
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
      //   ),
      //   titleTextStyle: TextStyle(
      //     fontSize: AppStyles.fontSize20,
      //     fontWeight: AppStyles.fontWeightSemiBold,
      //     color: AppColors.textPrimary,
      //   ),
      //   contentTextStyle: TextStyle(
      //     fontSize: AppStyles.fontSize16,
      //     color: AppColors.textSecondary,
      //   ),
      // ),

      // Bottom Sheet Theme
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColors.surface,
        elevation: AppConstants.elevation8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppConstants.radiusLarge),
          ),
        ),
      ),

      // List Tile Theme
      listTileTheme: ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppConstants.spacing16,
          vertical: AppConstants.spacing8,
        ),
        iconColor: AppColors.textSecondary,
        textColor: AppColors.textPrimary,
      ),

      // Divider Theme
      dividerTheme: DividerThemeData(
        color: AppColors.border,
        thickness: 1.0,
        space: 1.0,
      ),

      // Icon Theme
      iconTheme: IconThemeData(
        color: AppColors.textSecondary,
        size: AppConstants.iconSizeMedium,
      ),

      // Primary Icon Theme
      primaryIconTheme: IconThemeData(
        color: AppColors.primary,
        size: AppConstants.iconSizeMedium,
      ),
    );
  }

  /// Dark theme configuration
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      fontFamily: AppStyles.fontFamily,

      // Color Scheme
      colorScheme: _darkColorScheme,

      // Text Theme
      textTheme: _buildTextTheme(AppColors.textOnDark),

      // Scaffold Background
      scaffoldBackgroundColor: AppColors.backgroundDark,

      // App Bar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.surfaceDark,
        foregroundColor: AppColors.textOnDark,
        elevation: AppConstants.elevation2,
        shadowColor: AppColors.shadow,
        titleTextStyle: TextStyle(
          fontSize: AppStyles.fontSize20,
          fontWeight: AppStyles.fontWeightSemiBold,
          color: AppColors.textOnDark,
        ),
        toolbarHeight: AppConstants.appBarHeight,
      ),

      // Button Themes (same as light but with dark colors)
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textOnPrimary,
          elevation: AppConstants.elevation2,
          padding: EdgeInsets.symmetric(
            horizontal: AppConstants.spacing16,
            vertical: AppConstants.spacing12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          ),
        ),
      ),

      // Card Theme (Dark)
      // cardTheme: CardTheme(
      //   color: AppColors.surfaceDark,
      //   elevation: AppConstants.elevation1,
      //   shadowColor: AppColors.shadow,
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      //   ),
      //   margin: EdgeInsets.all(AppConstants.spacing8),
      // ),

      // Dialog Theme (Dark)
      // dialogTheme: DialogTheme(
      //   backgroundColor: AppColors.surfaceDark,
      //   elevation: AppConstants.elevation8,
      //   shadowColor: AppColors.shadow,
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
      //   ),
      //   titleTextStyle: TextStyle(
      //     fontSize: AppStyles.fontSize20,
      //     fontWeight: AppStyles.fontWeightSemiBold,
      //     color: AppColors.textOnDark,
      //   ),
      //   contentTextStyle: TextStyle(
      //     fontSize: AppStyles.fontSize16,
      //     color: AppColors.textSecondaryDark,
      //   ),
      // ),

      // Icon Theme (Dark)
      iconTheme: IconThemeData(
        color: AppColors.textSecondaryDark,
        size: AppConstants.iconSizeMedium,
      ),
    );
  }

  /// Light color scheme
  static const ColorScheme _lightColorScheme = ColorScheme.light(
    primary: AppColors.primary,
    primaryContainer: AppColors.primaryLight,
    secondary: AppColors.secondary,
    secondaryContainer: AppColors.secondaryLight,
    error: AppColors.error,
    errorContainer: AppColors.errorLight,
    surface: AppColors.surface,
    onPrimary: AppColors.textOnPrimary,
    onSecondary: AppColors.textOnPrimary,
    onError: AppColors.textOnPrimary,
    onSurface: AppColors.textPrimary,
    outline: AppColors.border,
    background: AppColors.background,
    onBackground: AppColors.textPrimary,
  );

  /// Dark color scheme
  static const ColorScheme _darkColorScheme = ColorScheme.dark(
    primary: AppColors.primary,
    primaryContainer: AppColors.primaryDark,
    secondary: AppColors.secondary,
    secondaryContainer: AppColors.secondaryDark,
    error: AppColors.error,
    errorContainer: AppColors.errorDark,
    surface: AppColors.surfaceDark,
    onPrimary: AppColors.textOnPrimary,
    onSecondary: AppColors.textOnPrimary,
    onError: AppColors.textOnPrimary,
    onSurface: AppColors.textOnDark,
    outline: AppColors.borderDark,
    background: AppColors.backgroundDark,
    onBackground: AppColors.textOnDark,
  );

  /// Build text theme with specified color
  static TextTheme _buildTextTheme(Color baseColor) {
    return TextTheme(
      // Headlines
      headlineLarge: TextStyle(
        fontSize: AppStyles.fontSize32,
        fontWeight: AppStyles.fontWeightBold,
        color: baseColor,
        height: AppStyles.lineHeightTitle,
      ),
      headlineMedium: TextStyle(
        fontSize: AppStyles.fontSize28,
        fontWeight: AppStyles.fontWeightBold,
        color: baseColor,
        height: AppStyles.lineHeightTitle,
      ),
      headlineSmall: TextStyle(
        fontSize: AppStyles.fontSize24,
        fontWeight: AppStyles.fontWeightSemiBold,
        color: baseColor,
        height: AppStyles.lineHeightTitle,
      ),

      // Titles
      titleLarge: TextStyle(
        fontSize: AppStyles.fontSize22,
        fontWeight: AppStyles.fontWeightSemiBold,
        color: baseColor,
        height: AppStyles.lineHeightTitle,
      ),
      titleMedium: TextStyle(
        fontSize: AppStyles.fontSize20,
        fontWeight: AppStyles.fontWeightMedium,
        color: baseColor,
        height: AppStyles.lineHeightBody,
      ),
      titleSmall: TextStyle(
        fontSize: AppStyles.fontSize18,
        fontWeight: AppStyles.fontWeightMedium,
        color: baseColor,
        height: AppStyles.lineHeightBody,
      ),

      // Body text
      bodyLarge: TextStyle(
        fontSize: AppStyles.fontSize16,
        fontWeight: AppStyles.fontWeightRegular,
        color: baseColor,
        height: AppStyles.lineHeightBody,
      ),
      bodyMedium: TextStyle(
        fontSize: AppStyles.fontSize14,
        fontWeight: AppStyles.fontWeightRegular,
        color: baseColor,
        height: AppStyles.lineHeightBody,
      ),
      bodySmall: TextStyle(
        fontSize: AppStyles.fontSize12,
        fontWeight: AppStyles.fontWeightRegular,
        color: baseColor,
        height: AppStyles.lineHeightBody,
      ),

      // Labels
      labelLarge: TextStyle(
        fontSize: AppStyles.fontSize14,
        fontWeight: AppStyles.fontWeightMedium,
        color: baseColor,
        height: AppStyles.lineHeightBody,
      ),
      labelMedium: TextStyle(
        fontSize: AppStyles.fontSize12,
        fontWeight: AppStyles.fontWeightMedium,
        color: baseColor,
        height: AppStyles.lineHeightBody,
      ),
      labelSmall: TextStyle(
        fontSize: AppStyles.fontSize10,
        fontWeight: AppStyles.fontWeightMedium,
        color: baseColor,
        height: AppStyles.lineHeightBody,
      ),
    );
  }
}

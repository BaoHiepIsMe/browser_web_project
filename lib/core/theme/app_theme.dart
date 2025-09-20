import 'package:flutter/material.dart';
import 'app_styles.dart';
import 'app_constants.dart';
import 'theme.dart';

/// Comprehensive app-wide theme management
/// This file provides high-level theme management and configuration
/// for the entire browser application
class AppThemeManager {
  // Private constructor to prevent instantiation
  AppThemeManager._();

  // ========== THEME MODE MANAGEMENT ==========
  static ThemeMode _currentThemeMode = ThemeMode.system;

  /// Get current theme mode
  static ThemeMode get currentThemeMode => _currentThemeMode;

  /// Set theme mode
  static void setThemeMode(ThemeMode mode) {
    _currentThemeMode = mode;
  }

  /// Check if current theme is dark
  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  /// Check if current theme is light
  static bool isLightMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light;
  }

  // ========== THEME GETTERS ==========
  /// Get light theme
  static ThemeData get lightTheme => AppTheme.lightTheme;

  /// Get dark theme
  static ThemeData get darkTheme => AppTheme.darkTheme;

  // ========== DYNAMIC COLOR GETTERS ==========
  /// Get primary color based on current theme
  static Color getPrimaryColor(BuildContext context) {
    return Theme.of(context).colorScheme.primary;
  }

  /// Get background color based on current theme
  static Color getBackgroundColor(BuildContext context) {
    return Theme.of(context).colorScheme.background;
  }

  /// Get surface color based on current theme
  static Color getSurfaceColor(BuildContext context) {
    return Theme.of(context).colorScheme.surface;
  }

  /// Get text color based on current theme
  static Color getTextColor(BuildContext context) {
    return Theme.of(context).colorScheme.onSurface;
  }

  /// Get secondary text color based on current theme
  static Color getSecondaryTextColor(BuildContext context) {
    return isDarkMode(context)
        ? AppColors.textSecondaryDark
        : AppColors.textSecondary;
  }

  /// Get border color based on current theme
  static Color getBorderColor(BuildContext context) {
    return isDarkMode(context) ? AppColors.borderDark : AppColors.border;
  }
}

/// Browser-specific theme configurations
/// Extends the base theme with browser-specific styling
class BrowserTheme {
  // Private constructor to prevent instantiation
  BrowserTheme._();

  // ========== BROWSER SPECIFIC COLORS ==========
  /// Get browser background color
  static Color get browserBackgroundColor => AppColors.browserBackground;

  /// Get search bar background color
  static Color get searchBarBackgroundColor => AppColors.searchBarBackground;

  /// Get active blue color (for buttons and interactive elements)
  static Color get activeBlueColor => AppColors.activeBlue;

  // ========== BROWSER COMPONENT THEMES ==========
  /// Search bar decoration
  static BoxDecoration getSearchBarDecoration({
    Color? backgroundColor,
    double borderRadius = AppConstants.radius10,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
      color: backgroundColor ?? searchBarBackgroundColor,
    );
  }

  /// Browser toolbar decoration
  static BoxDecoration getBrowserToolbarDecoration({
    Color? backgroundColor,
    double borderRadius = AppConstants.radiusMedium,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
      color: backgroundColor ?? browserBackgroundColor,
    );
  }

  /// Floating action button theme for browser
  static FloatingActionButtonThemeData getBrowserFABTheme() {
    return FloatingActionButtonThemeData(
      backgroundColor: browserBackgroundColor,
      foregroundColor: activeBlueColor,
      elevation: AppConstants.elevation0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusRound),
        side: BorderSide(
          color: AppColors.black,
          width: AppConstants.borderSideWidth,
        ),
      ),
    );
  }

  /// Tab container decoration
  static BoxDecoration getTabContainerDecoration({
    Color? backgroundColor,
    Color? selectedColor,
    bool isSelected = false,
  }) {
    return BoxDecoration(
      color:
          isSelected
              ? (selectedColor ?? AppColors.white)
              : (backgroundColor ?? AppColors.lightBlue100),
      borderRadius: BorderRadius.circular(AppConstants.radius16),
      boxShadow:
          isSelected
              ? [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: AppConstants.elevation2,
                  offset: const Offset(0, 1),
                ),
              ]
              : null,
    );
  }

  // ========== TEXT STYLES FOR BROWSER ==========
  /// URL/Search input text style
  static TextStyle getUrlInputStyle() {
    return const TextStyle(
      fontSize: AppStyles.fontSize16,
      fontWeight: AppStyles.fontWeightRegular,
      color: AppColors.textPrimary,
      height: AppStyles.lineHeightBody,
    );
  }

  /// Search hint text style
  static TextStyle getSearchHintStyle() {
    return const TextStyle(
      fontSize: AppStyles.fontSize16,
      fontWeight: AppStyles.fontWeightRegular,
      color: AppColors.textTertiary,
      height: AppStyles.lineHeightBody,
    );
  }

  /// Tab title text style
  static TextStyle getTabTitleStyle({Color? color}) {
    return TextStyle(
      fontSize: AppStyles.fontSize14,
      fontWeight: AppStyles.fontWeightMedium,
      color: color ?? AppColors.textPrimary,
      height: AppStyles.lineHeightBody,
      overflow: TextOverflow.ellipsis,
    );
  }

  /// Browser button text style
  static TextStyle getBrowserButtonStyle({Color? color}) {
    return TextStyle(
      fontSize: AppStyles.fontSize16,
      fontWeight: AppStyles.fontWeightMedium,
      color: color ?? AppColors.textOnPrimary,
      height: AppStyles.lineHeightCompact,
    );
  }

  // ========== BROWSER LAYOUT CONSTANTS ==========
  /// Search bar padding
  static EdgeInsets get searchBarPadding => AppSpacing.horizontal12;

  /// Browser toolbar padding
  static EdgeInsets get toolbarPadding => AppSpacing.all8;

  /// Tab container padding
  static EdgeInsets get tabContainerPadding => AppSpacing.all12;

  /// Browser screen padding
  static EdgeInsets get screenPadding => const EdgeInsets.symmetric(
    horizontal: AppConstants.spacing8,
    vertical: AppConstants.spacing8,
  );

  // ========== BROWSER ANIMATIONS ==========
  /// Page transition duration
  static Duration get pageTransitionDuration =>
      AppConstants.durationPageTransition;

  /// Search suggestion animation duration
  static Duration get suggestionAnimationDuration => AppConstants.durationFast;

  /// Tab switch animation duration
  static Duration get tabSwitchDuration => AppConstants.durationMedium;

  // ========== BROWSER SPECIFIC MEASUREMENTS ==========
  /// Search bar height
  static double get searchBarHeight => AppConstants.inputHeight;

  /// Browser toolbar height
  static double get toolbarHeight => AppConstants.appBarHeight;

  /// Tab preview size
  static Size get tabPreviewSize => const Size(200, 300);

  /// Zoom controls size
  static double get zoomControlSize => AppConstants.iconSizeLarge;

  /// Full screen button size
  static double get fullScreenButtonSize => AppConstants.fabSize;
}

/// Settings and customization theme
class SettingsTheme {
  // Private constructor to prevent instantiation
  SettingsTheme._();

  // ========== SETTINGS COLORS ==========
  /// Pro upgrade background color
  static Color get proUpgradeColor => AppColors.orange;

  /// Theme selector color
  static Color get themeSelectorColor => AppColors.blue;

  /// Settings item background
  static Color get settingsItemBackground => AppColors.surface;

  // ========== SETTINGS DECORATIONS ==========
  /// Settings card decoration
  static BoxDecoration getSettingsCardDecoration() {
    return BoxDecoration(
      color: settingsItemBackground,
      borderRadius: BorderRadius.circular(AppConstants.radius10),
      boxShadow: [
        BoxShadow(
          color: AppColors.shadow,
          blurRadius: AppConstants.elevation1,
          offset: const Offset(0, 1),
        ),
      ],
    );
  }

  /// Pro upgrade decoration
  static BoxDecoration getProUpgradeDecoration() {
    return BoxDecoration(
      color: proUpgradeColor,
      borderRadius: BorderRadius.circular(AppConstants.radius10),
    );
  }

  /// Theme selector decoration
  static BoxDecoration getThemeSelectorDecoration() {
    return BoxDecoration(
      color: themeSelectorColor,
      borderRadius: BorderRadius.circular(AppConstants.radius10),
    );
  }

  // ========== SETTINGS TEXT STYLES ==========
  /// Settings title style
  static TextStyle getSettingsTitleStyle() {
    return const TextStyle(
      fontSize: AppStyles.fontSize20,
      fontWeight: AppStyles.fontWeightSemiBold,
      color: AppColors.textOnPrimary,
    );
  }

  /// Settings description style
  static TextStyle getSettingsDescriptionStyle() {
    return TextStyle(
      fontSize: AppStyles.fontSize14,
      fontWeight: AppStyles.fontWeightRegular,
      color: AppColors.grey600,
    );
  }

  /// Settings item title style
  static TextStyle getSettingsItemTitleStyle() {
    return const TextStyle(
      fontSize: AppStyles.fontSize16,
      fontWeight: AppStyles.fontWeightMedium,
      color: AppColors.textPrimary,
    );
  }
}

/// Utility extensions for theme access
extension ThemeExtensions on BuildContext {
  /// Get current theme data
  ThemeData get theme => Theme.of(this);

  /// Get current color scheme
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Get current text theme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Check if dark mode
  bool get isDarkMode => AppThemeManager.isDarkMode(this);

  /// Check if light mode
  bool get isLightMode => AppThemeManager.isLightMode(this);

  /// Get responsive padding based on screen size
  EdgeInsets get responsivePadding {
    final width = MediaQuery.of(this).size.width;
    if (width < AppConstants.breakpointMobile) {
      return AppSpacing.all16;
    } else if (width < AppConstants.breakpointTablet) {
      return AppSpacing.all24;
    } else {
      return AppSpacing.all32;
    }
  }

  /// Get responsive text scale
  double get textScaleFactor {
    final width = MediaQuery.of(this).size.width;
    if (width < AppConstants.breakpointMobile) {
      return 0.9;
    } else if (width < AppConstants.breakpointTablet) {
      return 1.0;
    } else {
      return 1.1;
    }
  }
}

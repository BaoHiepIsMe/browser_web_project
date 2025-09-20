import 'package:flutter/material.dart';

/// Application-wide constants for spacing, radius, duration, elevation and other measurements
/// This file contains all layout and animation constants used throughout the application
class AppConstants {
  // Private constructor to prevent instantiation
  AppConstants._();

  // ========== SPACING CONSTANTS ==========
  // Based on 8px grid system (common Flutter pattern)
  static const double spacing2 = 2.0;
  static const double spacing4 = 4.0;
  static const double spacing6 = 6.0;
  static const double spacing8 = 8.0;
  static const double spacing10 = 10.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing32 = 32.0;
  static const double spacing40 = 40.0;
  static const double spacing48 = 48.0;
  static const double spacing56 = 56.0;
  static const double spacing64 = 64.0;

  // ========== PADDING CONSTANTS ==========
  // Common padding values used in the project
  static const EdgeInsets paddingSmall = EdgeInsets.all(spacing8);
  static const EdgeInsets paddingMedium = EdgeInsets.all(spacing16);
  static const EdgeInsets paddingLarge = EdgeInsets.all(spacing24);
  static const EdgeInsets paddingExtraLarge = EdgeInsets.all(spacing32);

  static const EdgeInsets paddingHorizontalSmall = EdgeInsets.symmetric(
    horizontal: spacing8,
  );
  static const EdgeInsets paddingHorizontalMedium = EdgeInsets.symmetric(
    horizontal: spacing16,
  );
  static const EdgeInsets paddingHorizontalLarge = EdgeInsets.symmetric(
    horizontal: spacing24,
  );

  static const EdgeInsets paddingVerticalSmall = EdgeInsets.symmetric(
    vertical: spacing8,
  );
  static const EdgeInsets paddingVerticalMedium = EdgeInsets.symmetric(
    vertical: spacing16,
  );
  static const EdgeInsets paddingVerticalLarge = EdgeInsets.symmetric(
    vertical: spacing24,
  );

  // ========== MARGIN CONSTANTS ==========
  static const EdgeInsets marginSmall = EdgeInsets.all(spacing8);
  static const EdgeInsets marginMedium = EdgeInsets.all(spacing16);
  static const EdgeInsets marginLarge = EdgeInsets.all(spacing24);

  // ========== BORDER RADIUS CONSTANTS ==========
  // Based on project usage patterns
  static const double radiusNone = 0.0;
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 12.0;
  static const double radiusExtraLarge = 16.0;
  static const double radiusRound = 100.0; // For circular elements

  // Specific radius values found in project
  static const double radius10 = 10.0; // Found in project search bars
  static const double radius16 = 16.0; // Found in project containers

  // ========== BORDER RADIUS OBJECTS ==========
  static const BorderRadius borderRadiusSmall = BorderRadius.all(
    Radius.circular(radiusSmall),
  );
  static const BorderRadius borderRadiusMedium = BorderRadius.all(
    Radius.circular(radiusMedium),
  );
  static const BorderRadius borderRadiusLarge = BorderRadius.all(
    Radius.circular(radiusLarge),
  );
  static const BorderRadius borderRadiusExtraLarge = BorderRadius.all(
    Radius.circular(radiusExtraLarge),
  );
  static const BorderRadius borderRadiusRound = BorderRadius.all(
    Radius.circular(radiusRound),
  );

  // Project-specific border radius
  static const BorderRadius borderRadius10 = BorderRadius.all(
    Radius.circular(radius10),
  );
  static const BorderRadius borderRadius16 = BorderRadius.all(
    Radius.circular(radius16),
  );

  // ========== ELEVATION CONSTANTS ==========
  static const double elevation0 = 0.0;
  static const double elevation1 = 1.0;
  static const double elevation2 = 2.0;
  static const double elevation4 = 4.0;
  static const double elevation6 = 6.0;
  static const double elevation8 = 8.0;
  static const double elevation12 = 12.0;
  static const double elevation16 = 16.0;
  static const double elevation24 = 24.0;

  // ========== ICON SIZE CONSTANTS ==========
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  static const double iconSizeExtraLarge = 48.0;

  // Project-specific icon sizes
  static const double iconSize20 = 20.0; // Found in project
  static const double iconSize40 = 40.0;

  // ========== BUTTON SIZE CONSTANTS ==========
  static const double buttonHeightSmall = 32.0;
  static const double buttonHeightMedium = 40.0;
  static const double buttonHeightLarge = 48.0;
  static const double buttonHeightExtraLarge = 56.0;

  static const double buttonMinWidth = 64.0;
  static const double buttonMinWidthLarge = 88.0;

  // ========== APP BAR CONSTANTS ==========
  static const double appBarHeight = 56.0;
  static const double appBarHeightLarge = 64.0;
  static const double toolbarHeight = 56.0;

  // ========== ANIMATION DURATION CONSTANTS ==========
  static const Duration durationFast = Duration(milliseconds: 150);
  static const Duration durationMedium = Duration(milliseconds: 300);
  static const Duration durationSlow = Duration(milliseconds: 500);
  static const Duration durationExtraSlow = Duration(milliseconds: 800);

  // Page transition durations
  static const Duration durationPageTransition = Duration(milliseconds: 250);
  static const Duration durationDialogTransition = Duration(milliseconds: 200);
  static const Duration durationSnackBar = Duration(milliseconds: 4000);

  // Specific animation durations
  static const Duration durationRipple = Duration(milliseconds: 100);
  static const Duration durationButton = Duration(milliseconds: 200);
  static const Duration durationExpansion = Duration(milliseconds: 350);

  // ========== ANIMATION CURVE CONSTANTS ==========
  static const Curve curveStandard = Curves.easeInOut;
  static const Curve curveDecelerate = Curves.easeOut;
  static const Curve curveAccelerate = Curves.easeIn;
  static const Curve curveBounce = Curves.bounceOut;
  static const Curve curveElastic = Curves.elasticOut;

  // ========== GRID CONSTANTS ==========
  // Based on project grid spacing patterns
  static const double gridSpacing8 = 8.0;
  static const double gridSpacing12 = 12.0;
  static const double gridSpacing16 = 16.0;

  // Grid ratios
  static const double gridAspectRatio = 1.0;
  static const double gridAspectRatioWide = 16 / 9;
  static const double gridAspectRatioSquare = 1.0;

  // ========== DIVIDER CONSTANTS ==========
  static const double dividerThickness = 1.0;
  static const double dividerThicknessBold = 2.0;
  static const double dividerIndent = 16.0;

  // ========== BORDER WIDTH CONSTANTS ==========
  static const double borderWidthThin = 0.5;
  static const double borderWidthMedium = 1.0;
  static const double borderWidthThick = 2.0;
  static const double borderWidthExtraThick = 4.0;

  // ========== OPACITY CONSTANTS ==========
  static const double opacityDisabled = 0.38;
  static const double opacityMedium = 0.54;
  static const double opacityHigh = 0.87;
  static const double opacityFull = 1.0;

  // ========== Z-INDEX CONSTANTS ==========
  static const int zIndexBase = 0;
  static const int zIndexModal = 100;
  static const int zIndexTooltip = 200;
  static const int zIndexDropdown = 300;
  static const int zIndexOverlay = 400;
  static const int zIndexSnackBar = 500;

  // ========== SCREEN BREAKPOINTS ==========
  static const double breakpointMobile = 600.0;
  static const double breakpointTablet = 900.0;
  static const double breakpointDesktop = 1200.0;
  static const double breakpointLargeDesktop = 1600.0;

  // ========== LIST CONSTANTS ==========
  static const double listTileHeight = 56.0;
  static const double listTileHeightDense = 48.0;
  static const double listTileHeightLarge = 72.0;

  // ========== CARD CONSTANTS ==========
  static const double cardElevation = 2.0;
  static const double cardElevationHovered = 4.0;
  static const double cardElevationPressed = 8.0;

  // ========== INPUT CONSTANTS ==========
  static const double inputHeight = 48.0;
  static const double inputHeightSmall = 40.0;
  static const double inputHeightLarge = 56.0;

  static const double inputBorderWidth = 1.0;
  static const double inputBorderWidthFocused = 2.0;

  // ========== TAB CONSTANTS ==========
  static const double tabHeight = 46.0;
  static const double tabHeightLarge = 56.0;
  static const double tabIndicatorWeight = 2.0;

  // ========== BOTTOM NAVIGATION CONSTANTS ==========
  static const double bottomNavigationHeight = 80.0;
  static const double bottomNavigationHeightCompact = 56.0;

  // ========== FLOATING ACTION BUTTON CONSTANTS ==========
  static const double fabSize = 56.0;
  static const double fabSizeSmall = 40.0;
  static const double fabSizeLarge = 72.0;

  // ========== EXPANSION PANEL CONSTANTS ==========
  static const double expansionPanelHeaderHeight = 48.0;
  static const double expansionPanelHeaderHeightExpanded = 64.0;

  // ========== SLIDER CONSTANTS ==========
  static const double sliderThumbSize = 20.0;
  static const double sliderTrackHeight = 4.0;
  static const double sliderOverlayRadius = 24.0;

  // ========== PROGRESS INDICATOR CONSTANTS ==========
  static const double progressIndicatorSize = 40.0;
  static const double progressIndicatorSizeSmall = 20.0;
  static const double progressIndicatorSizeLarge = 60.0;
  static const double progressIndicatorStrokeWidth = 4.0;

  // ========== TOOLTIP CONSTANTS ==========
  static const double tooltipHeight = 32.0;
  static const Duration tooltipShowDuration = Duration(milliseconds: 1500);
  static const Duration tooltipWaitDuration = Duration(milliseconds: 0);

  // ========== SNACKBAR CONSTANTS ==========
  static const double snackBarHeight = 48.0;
  static const double snackBarHeightLarge = 68.0;
  static const Duration snackBarDisplayDuration = Duration(seconds: 4);

  // ========== DIALOG CONSTANTS ==========
  static const double dialogMaxWidth = 560.0;
  static const double dialogMinWidth = 280.0;
  static const EdgeInsets dialogPadding = EdgeInsets.all(24.0);
  static const EdgeInsets dialogContentPadding = EdgeInsets.fromLTRB(
    24.0,
    20.0,
    24.0,
    24.0,
  );

  // ========== BANNER CONSTANTS ==========
  static const double bannerHeight = 40.0;
  static const double bannerHeightLarge = 56.0;

  // ========== CHIP CONSTANTS ==========
  static const double chipHeight = 32.0;
  static const double chipHeightSmall = 24.0;
  static const double chipHeightLarge = 40.0;

  // ========== REFRESH INDICATOR CONSTANTS ==========
  static const double refreshIndicatorDisplacement = 40.0;
  static const double refreshIndicatorStrokeWidth = 2.0;

  // ========== SCROLL CONSTANTS ==========
  static const double scrollbarThickness = 8.0;
  static const double scrollbarMinThumbLength = 18.0;
  static const Radius scrollbarRadius = Radius.circular(4.0);

  // ========== PROJECT SPECIFIC CONSTANTS ==========
  // Values extracted from current project usage
  static const double browserBackgroundOpacity = 1.0;
  static const double searchBarBackgroundOpacity = 1.0;
  static const double fullScreenButtonRadius = 100.0;
  static const double borderSideWidth = 0.5;

  // Tab spacing from project
  static const double tabMainAxisSpacing = 12.0;
  static const double tabCrossAxisSpacing = 12.0;
}

/// Predefined edge insets for common spacing scenarios
class AppSpacing {
  // Private constructor to prevent instantiation
  AppSpacing._();

  // ========== SYMMETRIC PADDING ==========
  static const EdgeInsets horizontal4 = EdgeInsets.symmetric(
    horizontal: AppConstants.spacing4,
  );
  static const EdgeInsets horizontal8 = EdgeInsets.symmetric(
    horizontal: AppConstants.spacing8,
  );
  static const EdgeInsets horizontal12 = EdgeInsets.symmetric(
    horizontal: AppConstants.spacing12,
  );
  static const EdgeInsets horizontal16 = EdgeInsets.symmetric(
    horizontal: AppConstants.spacing16,
  );
  static const EdgeInsets horizontal20 = EdgeInsets.symmetric(
    horizontal: AppConstants.spacing20,
  );
  static const EdgeInsets horizontal24 = EdgeInsets.symmetric(
    horizontal: AppConstants.spacing24,
  );

  static const EdgeInsets vertical4 = EdgeInsets.symmetric(
    vertical: AppConstants.spacing4,
  );
  static const EdgeInsets vertical8 = EdgeInsets.symmetric(
    vertical: AppConstants.spacing8,
  );
  static const EdgeInsets vertical12 = EdgeInsets.symmetric(
    vertical: AppConstants.spacing12,
  );
  static const EdgeInsets vertical16 = EdgeInsets.symmetric(
    vertical: AppConstants.spacing16,
  );
  static const EdgeInsets vertical20 = EdgeInsets.symmetric(
    vertical: AppConstants.spacing20,
  );
  static const EdgeInsets vertical24 = EdgeInsets.symmetric(
    vertical: AppConstants.spacing24,
  );

  // ========== ALL SIDES PADDING ==========
  static const EdgeInsets all4 = EdgeInsets.all(AppConstants.spacing4);
  static const EdgeInsets all8 = EdgeInsets.all(AppConstants.spacing8);
  static const EdgeInsets all12 = EdgeInsets.all(AppConstants.spacing12);
  static const EdgeInsets all16 = EdgeInsets.all(AppConstants.spacing16);
  static const EdgeInsets all20 = EdgeInsets.all(AppConstants.spacing20);
  static const EdgeInsets all24 = EdgeInsets.all(AppConstants.spacing24);
  static const EdgeInsets all32 = EdgeInsets.all(AppConstants.spacing32);

  // ========== ONLY SIDES PADDING ==========
  static const EdgeInsets top8 = EdgeInsets.only(top: AppConstants.spacing8);
  static const EdgeInsets top16 = EdgeInsets.only(top: AppConstants.spacing16);
  static const EdgeInsets top24 = EdgeInsets.only(top: AppConstants.spacing24);

  static const EdgeInsets bottom8 = EdgeInsets.only(
    bottom: AppConstants.spacing8,
  );
  static const EdgeInsets bottom16 = EdgeInsets.only(
    bottom: AppConstants.spacing16,
  );
  static const EdgeInsets bottom24 = EdgeInsets.only(
    bottom: AppConstants.spacing24,
  );

  static const EdgeInsets left8 = EdgeInsets.only(left: AppConstants.spacing8);
  static const EdgeInsets left16 = EdgeInsets.only(
    left: AppConstants.spacing16,
  );
  static const EdgeInsets left24 = EdgeInsets.only(
    left: AppConstants.spacing24,
  );

  static const EdgeInsets right8 = EdgeInsets.only(
    right: AppConstants.spacing8,
  );
  static const EdgeInsets right16 = EdgeInsets.only(
    right: AppConstants.spacing16,
  );
  static const EdgeInsets right24 = EdgeInsets.only(
    right: AppConstants.spacing24,
  );

  // ========== CUSTOM COMBINATIONS ==========
  static const EdgeInsets dialogTitle = EdgeInsets.fromLTRB(24, 24, 24, 0);
  static const EdgeInsets dialogContent = EdgeInsets.fromLTRB(24, 20, 24, 24);
  static const EdgeInsets dialogActions = EdgeInsets.fromLTRB(8, 0, 8, 8);

  static const EdgeInsets listTileContent = EdgeInsets.symmetric(
    horizontal: AppConstants.spacing16,
    vertical: AppConstants.spacing8,
  );

  static const EdgeInsets cardContent = EdgeInsets.all(AppConstants.spacing16);
  static const EdgeInsets buttonContent = EdgeInsets.symmetric(
    horizontal: AppConstants.spacing16,
    vertical: AppConstants.spacing8,
  );

  static const EdgeInsets inputContent = EdgeInsets.symmetric(
    horizontal: AppConstants.spacing16,
    vertical: AppConstants.spacing12,
  );

  static const EdgeInsets tabBarContent = EdgeInsets.symmetric(
    horizontal: AppConstants.spacing16,
    vertical: AppConstants.spacing12,
  );

  static const EdgeInsets appBarContent = EdgeInsets.symmetric(
    horizontal: AppConstants.spacing16,
  );

  static const EdgeInsets screenPadding = EdgeInsets.all(
    AppConstants.spacing16,
  );
  static const EdgeInsets sectionPadding = EdgeInsets.all(
    AppConstants.spacing24,
  );
}

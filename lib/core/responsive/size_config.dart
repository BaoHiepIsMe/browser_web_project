/// 📐 Size Config
/// 
/// Dùng MediaQuery để lấy thông tin màn hình và tính toán responsive values.
/// Singleton pattern để dễ dàng access từ mọi nơi trong app.
/// 
/// Author: Browser Development Team
/// Date: October 31, 2025
library;

import 'package:flutter/material.dart';
import 'responsive_constants.dart';

/// SizeConfig Singleton Class
class SizeConfig {
  static SizeConfig? _instance;
  
  /// Screen width
  late double screenWidth;
  
  /// Screen height
  late double screenHeight;
  
  /// Screen orientation
  late Orientation orientation;
  
  /// Device pixel ratio
  late double pixelRatio;
  
  /// Text scale factor
  late double textScaleFactor;
  
  /// Status bar height
  late double statusBarHeight;
  
  /// Bottom navigation bar height
  late double bottomBarHeight;
  
  /// Safe area padding
  late EdgeInsets safeAreaPadding;
  
  /// Device type
  late MobileDeviceType deviceType;
  
  /// Private constructor
  SizeConfig._();
  
  /// Factory constructor
  factory SizeConfig() {
    _instance ??= SizeConfig._();
    return _instance!;
  }
  
  /// Initialize SizeConfig với BuildContext
  static void init(BuildContext context) {
    final instance = SizeConfig();
    final mediaQuery = MediaQuery.of(context);
    final size = mediaQuery.size;
    
    instance.screenWidth = size.width;
    instance.screenHeight = size.height;
    instance.orientation = mediaQuery.orientation;
    instance.pixelRatio = mediaQuery.devicePixelRatio;
    instance.textScaleFactor = mediaQuery.textScaleFactor;
    instance.statusBarHeight = mediaQuery.padding.top;
    instance.bottomBarHeight = mediaQuery.padding.bottom;
    instance.safeAreaPadding = mediaQuery.padding;
    instance.deviceType = ResponsiveConstants.getDeviceType(size.width);
  }
  
  // ========================================
  // 📱 DEVICE TYPE GETTERS
  // ========================================
  
  /// Check nếu device là small phone
  static bool get isSmallPhone => 
      _instance?.deviceType == MobileDeviceType.smallPhone;
  
  /// Check nếu device là phone
  static bool get isPhone => 
      _instance?.deviceType == MobileDeviceType.phone;
  
  /// Check nếu device là large phone
  static bool get isLargePhone => 
      _instance?.deviceType == MobileDeviceType.largePhone;
  
  /// Check nếu device là tablet
  static bool get isTablet => 
      _instance?.deviceType == MobileDeviceType.tablet;
  
  /// Check orientation portrait
  static bool get isPortrait => 
      _instance?.orientation == Orientation.portrait;
  
  /// Check orientation landscape
  static bool get isLandscape => 
      _instance?.orientation == Orientation.landscape;
  
  // ========================================
  // 📏 DIMENSION GETTERS
  // ========================================
  
  /// Get screen width
  static double get width => _instance?.screenWidth ?? 0;
  
  /// Get screen height
  static double get height => _instance?.screenHeight ?? 0;
  
  /// Get safe area width (excluding notches)
  static double get safeWidth => 
      width - (_instance?.safeAreaPadding.left ?? 0) - 
      (_instance?.safeAreaPadding.right ?? 0);
  
  /// Get safe area height (excluding status & bottom bars)
  static double get safeHeight => 
      height - (_instance?.safeAreaPadding.top ?? 0) - 
      (_instance?.safeAreaPadding.bottom ?? 0);
  
  // ========================================
  // 🎨 RESPONSIVE VALUES GETTERS
  // ========================================
  
  /// Get responsive padding dựa trên device type
  static double get padding {
    if (_instance == null) return ResponsiveConstants.phonePadding;
    return ResponsiveConstants.getPadding(_instance!.deviceType);
  }
  
  /// Get responsive button height
  static double get buttonHeight {
    if (_instance == null) return ResponsiveConstants.phoneButtonHeight;
    return ResponsiveConstants.getButtonHeight(_instance!.deviceType);
  }
  
  /// Get responsive icon size (base size 24)
  static double get iconSize {
    if (_instance == null) return ResponsiveConstants.phoneIconSize;
    return ResponsiveConstants.getIconSize(_instance!.deviceType);
  }
  
  /// Get responsive border radius
  static double get borderRadius {
    if (_instance == null) return ResponsiveConstants.phoneBorderRadius;
    return ResponsiveConstants.getBorderRadius(_instance!.deviceType);
  }
  
  // ========================================
  // 🔢 CALCULATION METHODS
  // ========================================
  
  /// Get width percentage (0-100)
  static double widthPercent(double percent) {
    return (width * percent) / 100;
  }
  
  /// Get height percentage (0-100)
  static double heightPercent(double percent) {
    return (height * percent) / 100;
  }
  
  /// Get safe width percentage
  static double safeWidthPercent(double percent) {
    return (safeWidth * percent) / 100;
  }
  
  /// Get safe height percentage
  static double safeHeightPercent(double percent) {
    return (safeHeight * percent) / 100;
  }
  
  /// Scale size dựa trên screen width (base = 375)
  static double scaleWidth(double size) {
    return (size * width) / ResponsiveConstants.defaultDesignSize.width;
  }
  
  /// Scale size dựa trên screen height (base = 812)
  static double scaleHeight(double size) {
    return (size * height) / ResponsiveConstants.defaultDesignSize.height;
  }
  
  /// Get responsive font size
  static double fontSize(String style) {
    if (_instance == null) {
      return ResponsiveConstants.phoneFontSizes[style] ?? 16.0;
    }
    return ResponsiveConstants.getFontSize(_instance!.deviceType, style);
  }
  
  /// Scale icon size
  static double scaledIconSize(double baseSize) {
    final baseIconSize = ResponsiveConstants.phoneIconSize;
    final currentIconSize = iconSize;
    return (baseSize * currentIconSize) / baseIconSize;
  }
  
  // ========================================
  // 📦 RESPONSIVE EDGE INSETS
  // ========================================
  
  /// Get responsive horizontal padding
  static EdgeInsets get horizontalPadding => 
      EdgeInsets.symmetric(horizontal: padding);
  
  /// Get responsive vertical padding
  static EdgeInsets get verticalPadding => 
      EdgeInsets.symmetric(vertical: padding);
  
  /// Get responsive padding all sides
  static EdgeInsets get allPadding => EdgeInsets.all(padding);
  
  /// Get responsive padding với custom multiplier
  static EdgeInsets customPadding({
    double? left,
    double? top,
    double? right,
    double? bottom,
  }) {
    final basePadding = padding;
    return EdgeInsets.only(
      left: left != null ? basePadding * left : 0,
      top: top != null ? basePadding * top : 0,
      right: right != null ? basePadding * right : 0,
      bottom: bottom != null ? basePadding * bottom : 0,
    );
  }
  
  // ========================================
  // 🎯 RESPONSIVE VALUE SELECTION
  // ========================================
  
  /// Chọn value dựa trên device type
  static T responsiveValue<T>({
    required T phone,
    T? smallPhone,
    T? largePhone,
    T? tablet,
  }) {
    if (_instance == null) return phone;
    
    switch (_instance!.deviceType) {
      case MobileDeviceType.smallPhone:
        return smallPhone ?? phone;
      case MobileDeviceType.phone:
        return phone;
      case MobileDeviceType.largePhone:
        return largePhone ?? phone;
      case MobileDeviceType.tablet:
        return tablet ?? largePhone ?? phone;
    }
  }
}

/// Extension methods cho BuildContext
extension ResponsiveContext on BuildContext {
  /// Get SizeConfig width
  double get screenWidth => SizeConfig.width;
  
  /// Get SizeConfig height
  double get screenHeight => SizeConfig.height;
  
  /// Get device type
  MobileDeviceType get deviceType => SizeConfig._instance?.deviceType ?? 
      MobileDeviceType.phone;
  
  /// Check if small phone
  bool get isSmallPhone => SizeConfig.isSmallPhone;
  
  /// Check if phone
  bool get isPhone => SizeConfig.isPhone;
  
  /// Check if large phone
  bool get isLargePhone => SizeConfig.isLargePhone;
  
  /// Check if tablet
  bool get isTablet => SizeConfig.isTablet;
  
  /// Check if portrait
  bool get isPortrait => SizeConfig.isPortrait;
  
  /// Check if landscape
  bool get isLandscape => SizeConfig.isLandscape;
  
  /// Get responsive padding
  double get responsivePadding => SizeConfig.padding;
  
  /// Get responsive font size
  double fontSize(String style) => SizeConfig.fontSize(style);
}

/// Extension methods cho num (int, double)
extension ResponsiveNum on num {
  /// Width percentage
  double get w => SizeConfig.widthPercent(toDouble());
  
  /// Height percentage
  double get h => SizeConfig.heightPercent(toDouble());
  
  /// Scale width
  double get sw => SizeConfig.scaleWidth(toDouble());
  
  /// Scale height
  double get sh => SizeConfig.scaleHeight(toDouble());
  
  /// Responsive font size (sp)
  double get sp => SizeConfig.scaleWidth(toDouble());
}

/// 📱 Responsive Constants
/// 
/// Chứa breakpoints và kích thước màn hình phổ biến cho Android & iOS.
/// Dành riêng cho mobile app, không bao gồm desktop/web.
/// 
/// Author: Browser Development Team
/// Date: October 31, 2025
library;

import 'package:flutter/material.dart';

/// Enum định nghĩa loại thiết bị mobile
enum MobileDeviceType {
  smallPhone,    // < 360dp width
  phone,         // 360-428dp width  
  largePhone,    // 428-600dp width
  tablet,        // >= 600dp width
}

/// Responsive Constants Class
class ResponsiveConstants {
  ResponsiveConstants._();
  
  // ========================================
  // 📏 BREAKPOINTS (Width-based)
  // ========================================
  
  /// Small phone: iPhone SE, Samsung Galaxy S series cũ
  static const double smallPhoneBreakpoint = 360.0;
  
  /// Standard phone: iPhone 12/13/14, Samsung Galaxy S23
  static const double phoneBreakpoint = 428.0;
  
  /// Large phone: iPhone Pro Max, Samsung Galaxy Ultra
  static const double largePhoneBreakpoint = 600.0;
  
  /// Tablet: iPad Mini, Samsung Galaxy Tab
  static const double tabletBreakpoint = 600.0;
  
  // ========================================
  // 📱 COMMON SCREEN SIZES (Android)
  // ========================================
  
  /// Small Android phones (360x640)
  static const Size androidSmall = Size(360, 640);
  
  /// Medium Android phones (360x740)
  static const Size androidMedium = Size(360, 740);
  
  /// Large Android phones (412x915)
  static const Size androidLarge = Size(412, 915);
  
  /// Android tablets (800x1280)
  static const Size androidTablet = Size(800, 1280);
  
  // ========================================
  // 🍎 COMMON SCREEN SIZES (iOS)
  // ========================================
  
  /// iPhone SE (375x667)
  static const Size iphoneSE = Size(375, 667);
  
  /// iPhone 8 (375x667)
  static const Size iphone8 = Size(375, 667);
  
  /// iPhone 11/XR (414x896)
  static const Size iphone11 = Size(414, 896);
  
  /// iPhone 12/13/14 (390x844)
  static const Size iphone14 = Size(390, 844);
  
  /// iPhone 14 Pro (393x852)
  static const Size iphone14Pro = Size(393, 852);
  
  /// iPhone 14 Pro Max (430x932)
  static const Size iphone14ProMax = Size(430, 932);
  
  /// iPad Mini (768x1024)
  static const Size ipadMini = Size(768, 1024);
  
  /// iPad Air/Pro 11" (834x1194)
  static const Size ipadAir = Size(834, 1194);
  
  /// iPad Pro 12.9" (1024x1366)
  static const Size ipadPro = Size(1024, 1366);
  
  // ========================================
  // 🎨 DESIGN SIZE (Base for scaling)
  // ========================================
  
  /// Design size mặc định - iPhone 14 Pro (393x852)
  /// Dùng làm base cho flutter_screenutil
  static const Size defaultDesignSize = iphone14Pro;
  
  /// Alternative: iPhone 11 design size (414x896)
  static const Size iphone11DesignSize = iphone11;
  
  // ========================================
  // 📐 SPACING & SIZING
  // ========================================
  
  /// Minimum touch target size (Material Design & iOS HIG)
  static const double minTouchTarget = 48.0;
  
  /// Standard padding cho small phones
  static const double smallPhonePadding = 12.0;
  
  /// Standard padding cho phones
  static const double phonePadding = 16.0;
  
  /// Standard padding cho large phones
  static const double largePhonePadding = 20.0;
  
  /// Standard padding cho tablets
  static const double tabletPadding = 24.0;
  
  /// Button height cho small phones
  static const double smallPhoneButtonHeight = 44.0;
  
  /// Button height cho phones
  static const double phoneButtonHeight = 48.0;
  
  /// Button height cho large phones  
  static const double largePhoneButtonHeight = 52.0;
  
  /// Button height cho tablets
  static const double tabletButtonHeight = 56.0;
  
  /// Icon size cho small phones
  static const double smallPhoneIconSize = 20.0;
  
  /// Icon size cho phones
  static const double phoneIconSize = 24.0;
  
  /// Icon size cho large phones
  static const double largePhoneIconSize = 28.0;
  
  /// Icon size cho tablets
  static const double tabletIconSize = 32.0;
  
  /// Border radius cho small phones
  static const double smallPhoneBorderRadius = 8.0;
  
  /// Border radius cho phones
  static const double phoneBorderRadius = 10.0;
  
  /// Border radius cho large phones
  static const double largePhoneBorderRadius = 12.0;
  
  /// Border radius cho tablets
  static const double tabletBorderRadius = 16.0;
  
  // ========================================
  // 🔤 FONT SIZES
  // ========================================
  
  /// Font size map cho small phones
  static const Map<String, double> smallPhoneFontSizes = {
    'h1': 22.0,
    'h2': 18.0,
    'h3': 16.0,
    'body': 14.0,
    'caption': 12.0,
  };
  
  /// Font size map cho phones
  static const Map<String, double> phoneFontSizes = {
    'h1': 24.0,
    'h2': 20.0,
    'h3': 18.0,
    'body': 16.0,
    'caption': 14.0,
  };
  
  /// Font size map cho large phones
  static const Map<String, double> largePhoneFontSizes = {
    'h1': 28.0,
    'h2': 22.0,
    'h3': 20.0,
    'body': 18.0,
    'caption': 16.0,
  };
  
  /// Font size map cho tablets
  static const Map<String, double> tabletFontSizes = {
    'h1': 32.0,
    'h2': 26.0,
    'h3': 22.0,
    'body': 20.0,
    'caption': 18.0,
  };
  
  // ========================================
  // 🛠️ HELPER METHODS
  // ========================================
  
  /// Xác định loại thiết bị dựa trên width
  static MobileDeviceType getDeviceType(double width) {
    if (width < smallPhoneBreakpoint) {
      return MobileDeviceType.smallPhone;
    } else if (width < phoneBreakpoint) {
      return MobileDeviceType.phone;
    } else if (width < largePhoneBreakpoint) {
      return MobileDeviceType.largePhone;
    } else {
      return MobileDeviceType.tablet;
    }
  }
  
  /// Lấy padding dựa trên device type
  static double getPadding(MobileDeviceType deviceType) {
    switch (deviceType) {
      case MobileDeviceType.smallPhone:
        return smallPhonePadding;
      case MobileDeviceType.phone:
        return phonePadding;
      case MobileDeviceType.largePhone:
        return largePhonePadding;
      case MobileDeviceType.tablet:
        return tabletPadding;
    }
  }
  
  /// Lấy button height dựa trên device type
  static double getButtonHeight(MobileDeviceType deviceType) {
    switch (deviceType) {
      case MobileDeviceType.smallPhone:
        return smallPhoneButtonHeight;
      case MobileDeviceType.phone:
        return phoneButtonHeight;
      case MobileDeviceType.largePhone:
        return largePhoneButtonHeight;
      case MobileDeviceType.tablet:
        return tabletButtonHeight;
    }
  }
  
  /// Lấy icon size dựa trên device type
  static double getIconSize(MobileDeviceType deviceType) {
    switch (deviceType) {
      case MobileDeviceType.smallPhone:
        return smallPhoneIconSize;
      case MobileDeviceType.phone:
        return phoneIconSize;
      case MobileDeviceType.largePhone:
        return largePhoneIconSize;
      case MobileDeviceType.tablet:
        return tabletIconSize;
    }
  }
  
  /// Lấy border radius dựa trên device type
  static double getBorderRadius(MobileDeviceType deviceType) {
    switch (deviceType) {
      case MobileDeviceType.smallPhone:
        return smallPhoneBorderRadius;
      case MobileDeviceType.phone:
        return phoneBorderRadius;
      case MobileDeviceType.largePhone:
        return largePhoneBorderRadius;
      case MobileDeviceType.tablet:
        return tabletBorderRadius;
    }
  }
  
  /// Lấy font size dựa trên device type và style
  static double getFontSize(MobileDeviceType deviceType, String style) {
    Map<String, double> fontSizes;
    
    switch (deviceType) {
      case MobileDeviceType.smallPhone:
        fontSizes = smallPhoneFontSizes;
        break;
      case MobileDeviceType.phone:
        fontSizes = phoneFontSizes;
        break;
      case MobileDeviceType.largePhone:
        fontSizes = largePhoneFontSizes;
        break;
      case MobileDeviceType.tablet:
        fontSizes = tabletFontSizes;
        break;
    }
    
    return fontSizes[style] ?? phoneFontSizes['body']!;
  }
  
  /// Check nếu là tablet
  static bool isTablet(double width) {
    return width >= tabletBreakpoint;
  }
  
  /// Check nếu là phone
  static bool isPhone(double width) {
    return width < tabletBreakpoint;
  }
  
  /// Check nếu là small phone
  static bool isSmallPhone(double width) {
    return width < smallPhoneBreakpoint;
  }
}

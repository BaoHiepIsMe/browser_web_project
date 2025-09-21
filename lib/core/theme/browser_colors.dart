import 'package:flutter/material.dart';

/// Custom color schemes cho browser app
class BrowserColors {
  // Dark mode colors - thiết kế riêng cho browser
  static const Color darkBackground = Color.fromRGBO(28, 27, 29, 1);           // GitHub dark background
  static const Color darkSurface = Color(0xFF161B22);              // Darker surface
  static const Color darkCard = Color.fromRGBO(49, 49, 50, 1);                 // Card background
  static const Color darkBorder = Color(0xFF30363D);               // Border color
  static const Color darkAccent = Color(0xFF58A6FF);               // Blue accent
  static const Color darkSecondary = Color(0xFF7C3AED);            // Purple accent
  static const Color darkText = Color(0xFFF0F6FC);                 // Primary text
  static const Color darkTextSecondary = Color(0xFF8B949E);        // Secondary text
  static const Color darkSuccess = Color(0xFF2EA043);              // Success green
  static const Color darkWarning = Color(0xFFDB6D28);              // Warning orange
  static const Color darkError = Color(0xFFF85149);                // Error red
  
  // Light mode colors - thiết kế sáng hiện đại
  static const Color lightBackground = Color.fromRGBO(246, 245, 248, 1);            // Very light gray
  static const Color lightSurface = Color(0xFFFFFFFF);             // Pure white
  static const Color lightCard = Color.fromRGBO(243, 242, 247, 1);               // Light card
  static const Color lightCard1 = Color.fromARGB(1, 243, 242, 1);                    // Light card
  static const Color lightBorder = Color.fromRGBO(230, 229, 234, 1);             // Light border
  static const Color lightAccent = Color(0xFF0969DA);             // Blue accent
  static const Color lightSecondary = Color(0xFF6F42C1);          // Purple accent
  static const Color lightText = Color(0xFF24292F);               // Dark text
  static const Color lightTextSecondary = Color(0xFF656D76);      // Secondary text
  static const Color lightSuccess = Color(0xFF1A7F37);            // Success green
  static const Color lightWarning = Color(0xFFBF8700);            // Warning orange
  static const Color lightError = Color(0xFFCF222E);              // Error red
  
  /// Get màu background cho scaffold
  static Color getScaffoldBackground(bool isDark) {
    return isDark ? darkBackground : lightBackground;
  }
  
  /// Get màu cho surface elements
  static Color getSurfaceColor(bool isDark) {
    return isDark ? darkSurface : lightSurface;
  }
  
  /// Get màu cho card elements
  static Color getCardColor(bool isDark) {
    return isDark ? darkCard : lightCard;
  }
  static Color getCardColor1(bool isDark) {
    return isDark ? darkCard : lightCard1;
  }
  
  /// Get màu border
  static Color getBorderColor(bool isDark) {
    return isDark ? darkBorder : lightBorder;
  }
  
  /// Get màu accent chính
  static Color getAccentColor(bool isDark) {
    return isDark ? darkAccent : lightAccent;
  }
  
  /// Get màu text chính
  static Color getPrimaryTextColor(bool isDark) {
    return isDark ? darkText : lightText;
  }
  
  /// Get màu text phụ
  static Color getSecondaryTextColor(bool isDark) {
    return isDark ? darkTextSecondary : lightTextSecondary;
  }
  
  /// Get màu cho floating action button
  static Color getFloatingActionButtonColor(bool isDark) {
    return isDark ? darkCard : lightCard;
  }
  
  /// Get màu cho floating action button border
  static Color getFloatingActionButtonBorderColor(bool isDark) {
    return isDark ? darkBorder : lightBorder;
  }
  
  /// Get màu icon cho floating action button
  static Color getFloatingActionButtonIconColor(bool isDark) {
    return isDark ? darkAccent : lightAccent;
  }
  
  /// Get màu cho progress indicator
  static Color getProgressIndicatorColor(bool isDark) {
    return isDark ? darkAccent : lightAccent;
  }
  
  /// Get shadow color
  static Color getShadowColor(bool isDark) {
    return isDark ? Colors.black26 : Colors.black12;
  }
  
  /// Get màu cho overlay khi typing
  static Color getOverlayColor(bool isDark) {
    return isDark ? Colors.black54 : Colors.black26;
  }
}
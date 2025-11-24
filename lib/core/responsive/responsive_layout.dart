/// 📱 Responsive Layout Widget
/// 
/// Widget tự động chọn layout phù hợp dựa trên breakpoint.
/// Hỗ trợ phone và tablet layout cho Android & iOS.
/// 
/// Author: Browser Development Team
/// Date: October 31, 2025
library;

import 'package:flutter/material.dart';
import 'size_config.dart';
import 'responsive_constants.dart';

/// Typedef cho widget builders
typedef ResponsiveWidgetBuilder = Widget Function(BuildContext context);

/// ResponsiveLayout Widget
/// 
/// Tự động switch giữa phone và tablet layout
/// 
/// Example:
/// ```dart
/// ResponsiveLayout(
///   phone: (context) => PhoneLayout(),
///   tablet: (context) => TabletLayout(),
/// )
/// ```
class ResponsiveLayout extends StatelessWidget {
  /// Builder cho phone layout (< 600dp)
  final ResponsiveWidgetBuilder phone;
  
  /// Builder cho tablet layout (>= 600dp)
  /// Nếu null, sẽ dùng phone layout
  final ResponsiveWidgetBuilder? tablet;
  
  /// Builder cho small phone layout (< 360dp)
  /// Nếu null, sẽ dùng phone layout
  final ResponsiveWidgetBuilder? smallPhone;
  
  /// Builder cho large phone layout (428-600dp)
  /// Nếu null, sẽ dùng phone layout
  final ResponsiveWidgetBuilder? largePhone;

  const ResponsiveLayout({
    super.key,
    required this.phone,
    this.tablet,
    this.smallPhone,
    this.largePhone,
  });

  @override
  Widget build(BuildContext context) {
    // Initialize SizeConfig
    SizeConfig.init(context);
    
    // Get device type
    final deviceType = context.deviceType;
    
    // Return appropriate layout
    switch (deviceType) {
      case MobileDeviceType.smallPhone:
        return smallPhone?.call(context) ?? phone(context);
      case MobileDeviceType.phone:
        return phone(context);
      case MobileDeviceType.largePhone:
        return largePhone?.call(context) ?? phone(context);
      case MobileDeviceType.tablet:
        return tablet?.call(context) ?? largePhone?.call(context) ?? phone(context);
    }
  }
}

/// ResponsiveLayoutView - Simplified version
/// 
/// Chỉ cần provide widgets thay vì builders
/// 
/// Example:
/// ```dart
/// ResponsiveLayoutView(
///   phone: PhoneWidget(),
///   tablet: TabletWidget(),
/// )
/// ```
class ResponsiveLayoutView extends StatelessWidget {
  final Widget phone;
  final Widget? tablet;
  final Widget? smallPhone;
  final Widget? largePhone;

  const ResponsiveLayoutView({
    super.key,
    required this.phone,
    this.tablet,
    this.smallPhone,
    this.largePhone,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      phone: (_) => phone,
      tablet: tablet != null ? (_) => tablet! : null,
      smallPhone: smallPhone != null ? (_) => smallPhone! : null,
      largePhone: largePhone != null ? (_) => largePhone! : null,
    );
  }
}

/// ResponsiveBuilder - Responsive với constraints
/// 
/// Rebuild khi size thay đổi (rotation, split screen)
/// 
/// Example:
/// ```dart
/// ResponsiveBuilder(
///   builder: (context, constraints) {
///     if (constraints.maxWidth < 600) {
///       return PhoneLayout();
///     }
///     return TabletLayout();
///   },
/// )
/// ```
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, BoxConstraints constraints) builder;

  const ResponsiveBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Re-initialize SizeConfig on every rebuild
        SizeConfig.init(context);
        return builder(context, constraints);
      },
    );
  }
}

/// OrientationLayout - Layout theo orientation
/// 
/// Example:
/// ```dart
/// OrientationLayout(
///   portrait: (context) => PortraitLayout(),
///   landscape: (context) => LandscapeLayout(),
/// )
/// ```
class OrientationLayout extends StatelessWidget {
  final ResponsiveWidgetBuilder portrait;
  final ResponsiveWidgetBuilder landscape;

  const OrientationLayout({
    super.key,
    required this.portrait,
    required this.landscape,
  });

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        SizeConfig.init(context);
        return orientation == Orientation.portrait
            ? portrait(context)
            : landscape(context);
      },
    );
  }
}

/// ResponsiveContainer - Container với padding tự động
/// 
/// Example:
/// ```dart
/// ResponsiveContainer(
///   child: YourWidget(),
/// )
/// ```
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final Color? color;
  final BoxDecoration? decoration;
  final AlignmentGeometry? alignment;
  final double? maxWidth;

  const ResponsiveContainer({
    super.key,
    required this.child,
    this.padding,
    this.color,
    this.decoration,
    this.alignment,
    this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    
    final responsivePadding = padding ?? SizeConfig.allPadding;
    final constraintMaxWidth = maxWidth ?? double.infinity;

    return Container(
      color: color,
      decoration: decoration,
      alignment: alignment,
      padding: responsivePadding,
      constraints: BoxConstraints(maxWidth: constraintMaxWidth),
      child: child,
    );
  }
}

/// ResponsivePadding - Padding tự động điều chỉnh
/// 
/// Example:
/// ```dart
/// ResponsivePadding(
///   child: YourWidget(),
/// )
/// ```
class ResponsivePadding extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final bool horizontal;
  final bool vertical;
  final bool all;

  const ResponsivePadding({
    super.key,
    required this.child,
    this.padding,
    this.horizontal = false,
    this.vertical = false,
    this.all = false,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    
    EdgeInsets responsivePadding;
    
    if (padding != null) {
      responsivePadding = padding!;
    } else if (horizontal) {
      responsivePadding = SizeConfig.horizontalPadding;
    } else if (vertical) {
      responsivePadding = SizeConfig.verticalPadding;
    } else if (all) {
      responsivePadding = SizeConfig.allPadding;
    } else {
      responsivePadding = SizeConfig.allPadding;
    }

    return Padding(
      padding: responsivePadding,
      child: child,
    );
  }
}

/// ResponsiveSizedBox - SizedBox với scale tự động
/// 
/// Example:
/// ```dart
/// ResponsiveSizedBox(
///   width: 100,
///   height: 50,
///   child: YourWidget(),
/// )
/// ```
class ResponsiveSizedBox extends StatelessWidget {
  final double? width;
  final double? height;
  final Widget? child;

  const ResponsiveSizedBox({
    super.key,
    this.width,
    this.height,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    
    final scaledWidth = width != null ? SizeConfig.scaleWidth(width!) : null;
    final scaledHeight = height != null ? SizeConfig.scaleHeight(height!) : null;

    return SizedBox(
      width: scaledWidth,
      height: scaledHeight,
      child: child,
    );
  }
}

/// BreakpointBuilder - Custom breakpoint logic
/// 
/// Example:
/// ```dart
/// BreakpointBuilder(
///   breakpoint: 500,
///   small: (context) => SmallLayout(),
///   large: (context) => LargeLayout(),
/// )
/// ```
class BreakpointBuilder extends StatelessWidget {
  final double breakpoint;
  final ResponsiveWidgetBuilder small;
  final ResponsiveWidgetBuilder large;

  const BreakpointBuilder({
    super.key,
    required this.breakpoint,
    required this.small,
    required this.large,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    return width < breakpoint ? small(context) : large(context);
  }
}

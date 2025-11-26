import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class ResponsiveUtils {
  // Breakpoints
  static const double mobileBreakpoint = 640;
  static const double tabletBreakpoint = 1024;
  static const double desktopBreakpoint = 1280;

  // Check platform
  static bool get isWeb => kIsWeb;

  // Get screen width category
  static ScreenType getScreenType(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < mobileBreakpoint) {
      return ScreenType.mobile;
    } else if (width < tabletBreakpoint) {
      return ScreenType.tablet;
    } else {
      return ScreenType.desktop;
    }
  }

  // Check if should use desktop layout
  static bool isDesktopLayout(BuildContext context) {
    return getScreenType(context) == ScreenType.desktop || 
           (isWeb && MediaQuery.of(context).size.width >= tabletBreakpoint);
  }

  // Check if should use mobile layout
  static bool isMobileLayout(BuildContext context) {
    return getScreenType(context) == ScreenType.mobile;
  }

  // Get responsive padding
  static EdgeInsets getResponsivePadding(BuildContext context) {
    final screenType = getScreenType(context);
    switch (screenType) {
      case ScreenType.mobile:
        return const EdgeInsets.symmetric(horizontal: 16);
      case ScreenType.tablet:
        return const EdgeInsets.symmetric(horizontal: 32);
      case ScreenType.desktop:
        return const EdgeInsets.symmetric(horizontal: 48);
    }
  }

  // Get max content width for web
  static double getMaxContentWidth(BuildContext context) {
    final screenType = getScreenType(context);
    switch (screenType) {
      case ScreenType.mobile:
        return double.infinity;
      case ScreenType.tablet:
        return 1200;
      case ScreenType.desktop:
        return 1600;
    }
  }

  // Get responsive grid columns
  static int getResponsiveColumns(BuildContext context) {
    final screenType = getScreenType(context);
    switch (screenType) {
      case ScreenType.mobile:
        return 1;
      case ScreenType.tablet:
        return 2;
      case ScreenType.desktop:
        return 4;
    }
  }
}

enum ScreenType {
  mobile,
  tablet,
  desktop,
}


import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class ResponsiveHelper {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < AppConstants.mobileBreakpoint;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= AppConstants.mobileBreakpoint &&
      MediaQuery.of(context).size.width < AppConstants.tabletBreakpoint;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= AppConstants.tabletBreakpoint;

  static double contentPadding(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width > AppConstants.desktopMaxWidth) {
      return (width - AppConstants.desktopMaxWidth) / 2 + 24;
    } else if (width > AppConstants.tabletBreakpoint) {
      return 32;
    } else if (width > AppConstants.mobileBreakpoint) {
      return 24;
    }
    return 16;
  }

  static int gridCrossAxisCount(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width >= AppConstants.desktopMaxWidth) {
      return 4;
    } else if (width >= AppConstants.tabletBreakpoint) {
      return 3;
    } else if (width >= 480) {
      return 2;
    }
    return 1;
  }
}

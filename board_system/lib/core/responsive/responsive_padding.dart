import 'package:flutter/material.dart';
import 'screen_breakpoints.dart';

/// Provides responsive padding values based on screen width.
class ResponsivePadding {
  ResponsivePadding._();

  /// Returns horizontal padding that adapts to the screen size.
  static double horizontal(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= ScreenBreakpoints.desktop) return 64;
    if (width >= ScreenBreakpoints.tablet) return 32;
    if (width >= ScreenBreakpoints.mobile) return 24;
    return 16;
  }

  /// Returns vertical padding that adapts to the screen size.
  static double vertical(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= ScreenBreakpoints.tablet) return 24;
    if (width >= ScreenBreakpoints.mobile) return 20;
    return 16;
  }

  /// Returns an [EdgeInsets] with responsive horizontal and vertical padding.
  static EdgeInsets all(BuildContext context) {
    return EdgeInsets.symmetric(
      horizontal: horizontal(context),
      vertical: vertical(context),
    );
  }
}

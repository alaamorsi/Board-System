import 'package:flutter/material.dart';
import 'screen_breakpoints.dart';

/// Provides screen size information and helper methods
/// for building responsive UIs.
///
/// Initialize in the top-level widget using [SizeConfig.init].
/// Then use the static helpers anywhere in the app.
class SizeConfig {
  SizeConfig._();

  static late double screenWidth;
  static late double screenHeight;
  static late double blockSizeHorizontal;
  static late double blockSizeVertical;

  /// Call this once at the top of your widget tree (e.g., in App widget).
  static void init(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    screenWidth = mediaQuery.size.width;
    screenHeight = mediaQuery.size.height;
    blockSizeHorizontal = screenWidth / 100;
    blockSizeVertical = screenHeight / 100;
  }

  // ──────────────────────────────────────────────
  //  Device-type helpers
  // ──────────────────────────────────────────────

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < ScreenBreakpoints.mobile;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= ScreenBreakpoints.mobile &&
      MediaQuery.of(context).size.width < ScreenBreakpoints.tablet;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= ScreenBreakpoints.tablet;

  // ──────────────────────────────────────────────
  //  Orientation helper
  // ──────────────────────────────────────────────

  static bool isLandscape(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.landscape;

  static bool isPortrait(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.portrait;
}

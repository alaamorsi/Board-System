import 'package:flutter/material.dart';
import 'screen_breakpoints.dart';

/// A widget that renders different layouts based on the current screen width.
///
/// Usage:
/// ```dart
/// ResponsiveLayout(
///   mobile: MobileHomeView(),
///   tablet: TabletHomeView(),   // optional – falls back to mobile
///   desktop: DesktopHomeView(), // optional – falls back to tablet → mobile
/// )
/// ```
class ResponsiveLayout extends StatelessWidget {
  /// Required – layout for phones (< 600 dp).
  final Widget mobile;

  /// Optional – layout for tablets (600–1024 dp).
  /// Falls back to [mobile] if not provided.
  final Widget? tablet;

  /// Optional – layout for desktops (≥ 1024 dp).
  /// Falls back to [tablet] → [mobile] if not provided.
  final Widget? desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= ScreenBreakpoints.tablet) {
          return desktop ?? tablet ?? mobile;
        } else if (constraints.maxWidth >= ScreenBreakpoints.mobile) {
          return tablet ?? mobile;
        } else {
          return mobile;
        }
      },
    );
  }
}

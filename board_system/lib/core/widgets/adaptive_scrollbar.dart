import 'package:flutter/material.dart';
import '../utils/platform_info.dart';

/// A scrollbar wrapper that shows a visible scrollbar on desktop/web
/// and hides it on mobile (where swipe scrolling is natural).
///
/// If you pass a [controller], make sure the same controller is also
/// passed to the child ScrollView.
class AdaptiveScrollbar extends StatelessWidget {
  final Widget child;
  final ScrollController? controller;

  const AdaptiveScrollbar({
    super.key,
    required this.child,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    // Show explicit scrollbar on desktop & web
    if (PlatformInfo.isDesktopOS || PlatformInfo.isWeb) {
      return Scrollbar(
        controller: controller,
        // Only force thumb visibility when a controller is provided,
        // otherwise let Flutter manage it to avoid ScrollPosition errors.
        thumbVisibility: controller != null,
        child: child,
      );
    }
    return child;
  }
}

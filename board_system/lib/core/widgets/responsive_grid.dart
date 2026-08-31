import 'package:flutter/material.dart';
import '../responsive/screen_breakpoints.dart';

/// A grid that automatically adjusts the number of columns
/// based on the available width.
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double childAspectRatio;
  final double spacing;

  /// Optional: force a specific column count (overrides auto-calculation).
  final int? crossAxisCount;

  const ResponsiveGrid({
    super.key,
    required this.children,
    this.childAspectRatio = 1.0,
    this.spacing = 16,
    this.crossAxisCount,
  });

  int _columnCount(double width) {
    if (crossAxisCount != null) return crossAxisCount!;
    if (width >= ScreenBreakpoints.desktop) return 4;
    if (width >= ScreenBreakpoints.tablet) return 3;
    if (width >= ScreenBreakpoints.mobile) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = _columnCount(constraints.maxWidth);
        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: columns,
          childAspectRatio: childAspectRatio,
          mainAxisSpacing: spacing,
          crossAxisSpacing: spacing,
          children: children,
        );
      },
    );
  }
}

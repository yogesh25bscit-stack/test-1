import 'package:flutter/material.dart';

abstract final class Responsive {
  static const double tabletBreakpoint = 720;
  static const double desktopBreakpoint = 1040;
  static const double maxContentWidth = 1080;

  static bool isCompact(BuildContext context) =>
      MediaQuery.sizeOf(context).width < tabletBreakpoint;

  static bool useRail(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tabletBreakpoint;

  static bool isWide(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 860;

  static EdgeInsets pagePadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= desktopBreakpoint) {
      return const EdgeInsets.fromLTRB(28, 20, 28, 32);
    }
    if (width >= tabletBreakpoint) {
      return const EdgeInsets.fromLTRB(24, 18, 24, 28);
    }
    return const EdgeInsets.fromLTRB(16, 14, 16, 28);
  }
}

/// Centers content cleanly on large phones, foldables, and tablets.
class ResponsiveContainer extends StatelessWidget {
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = Responsive.maxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

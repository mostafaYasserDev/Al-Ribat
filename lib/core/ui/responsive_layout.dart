import 'package:flutter/material.dart';

/// Shared responsive breakpoints and framing helpers for Al-Ribat.
///
/// Design goals:
/// - Phones (`< 600px`): exact compact mobile layout (zero regression).
/// - Medium / 7" Tablets (`600..1023px`): frosted side rail + balanced max width.
/// - Expanded / 10"+ Tablets & Desktop (`>= 1024px`): wide side rail + multi-column layouts.
abstract final class ResponsiveBreakpoints {
  static const double medium = 600;
  static const double expanded = 1024;
  static const double splitHome = 900;

  static bool isCompact(BuildContext context) =>
      MediaQuery.sizeOf(context).width < medium;

  static bool isTabletOrLarger(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= medium;

  static bool isExpanded(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= expanded;

  static bool isSplitHome(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= splitHome;

  static int projectsGridColumns(double width) {
    if (width >= expanded) return 4;
    if (width >= medium) return 3;
    return 2;
  }
}

/// Centers content horizontally on tablet/desktop viewports so cards and forms
/// keep crisp, readable proportions without stretching awkwardly across wide displays.
class ResponsiveCenterFrame extends StatelessWidget {
  const ResponsiveCenterFrame({
    super.key,
    required this.child,
    this.maxWidth = 820,
    this.padding = EdgeInsets.zero,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}

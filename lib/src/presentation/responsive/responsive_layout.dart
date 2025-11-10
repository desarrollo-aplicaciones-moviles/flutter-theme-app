import 'package:flutter/material.dart';

/// ResponsiveLayout: un helper simple para construir UIs adaptativas.
/// Uso:
/// ResponsiveLayout(
///   mobile: (context) => MobileWidget(),
///   tablet: (context) => TabletWidget(),
///   desktop: (context) => DesktopWidget(),
/// )
class ResponsiveLayout extends StatelessWidget {
  final WidgetBuilder mobile;
  final WidgetBuilder? tablet;
  final WidgetBuilder? desktop;

  const ResponsiveLayout({
    Key? key,
    required this.mobile,
    this.tablet,
    this.desktop,
  }) : super(key: key);

  static bool isMobile(BuildContext context) => MediaQuery.of(context).size.width < 600;
  static bool isTablet(BuildContext context) => MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width < 1024;
  static bool isDesktop(BuildContext context) => MediaQuery.of(context).size.width >= 1024;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 1024 && desktop != null) return desktop!(context);
    if (width >= 600 && tablet != null) return tablet!(context);
    return mobile(context);
  }
}

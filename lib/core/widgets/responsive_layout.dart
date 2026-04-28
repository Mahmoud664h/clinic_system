import 'package:flutter/material.dart';
import 'package:clinic_system/core/utils/responsive.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget desktop;
  final Widget? tablet;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    required this.desktop,
    this.tablet,
  });

  @override
  Widget build(BuildContext context) {
    if (Responsive.isDesktop(context)) {
      return desktop;
    }

    if (Responsive.isTablet(context)) {
      return tablet ?? desktop;
    }

    return mobile;
  }
}
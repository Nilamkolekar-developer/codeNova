import 'package:codenova/utils/constants/breakpoints.dart';
import 'package:codenova/utils/constants/device_type.dart';
import 'package:flutter/material.dart';

class ResponsiveHelper {
  static DeviceType getDeviceType(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    if (width < Breakpoints.mobile) return DeviceType.mobile;
    if (width < Breakpoints.tablet) return DeviceType.tablet;
    return DeviceType.desktop;
  }

  static bool isMobile(BuildContext context) =>
      getDeviceType(context) == DeviceType.mobile;

  static bool isDesktop(BuildContext context) =>
      getDeviceType(context) == DeviceType.desktop;

  /// Picks one value for the current screen size.
  static T value<T>(
    BuildContext context, {
    required T mobile,
    required T tablet,
    required T desktop,
  }) {
    switch (getDeviceType(context)) {
      case DeviceType.mobile:
        return mobile;
      case DeviceType.tablet:
        return tablet;
      case DeviceType.desktop:
        return desktop;
    }
  }

  static double getResponsivePadding(BuildContext context) =>
      value(context, mobile: 18, tablet: 32, desktop: 56);

  /// Width that is really free for content inside a page section.
  static double contentWidth(BuildContext context) {
    final double free =
        MediaQuery.sizeOf(context).width - getResponsivePadding(context) * 2;
    return free > 1200 ? 1200 : free;
  }
}

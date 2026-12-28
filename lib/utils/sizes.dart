import 'dart:ui';

import 'package:flutter/material.dart';

class Sizes {
  static const double maxContentWidth = 1200;
  static const double topBarHeight = 40;
  static const double navBarHeight = 76;

  /// Space at the top of every page so content starts below the menu bar.
  static const double pageTop = 158;

  /// Size that grows smoothly from [min] on a phone to [max] on a desktop.
  static double fluid(BuildContext context, double min, double max) {
    final double width = MediaQuery.sizeOf(context).width;
    final double t = ((width - 375) / (1280 - 375)).clamp(0.0, 1.0);
    return lerpDouble(min, max, t) ?? max;
  }
}
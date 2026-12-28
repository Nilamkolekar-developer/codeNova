import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/utils/fonts.dart';
import 'package:codenova/utils/sizes.dart';
import 'package:flutter/material.dart';

class TextStyles {
  static TextStyle _heading(double size) => TextStyle(
    fontFamily: Fonts.heading,
    fontWeight: FontWeight.w700,
    fontSize: size,
    height: 1.18,
    letterSpacing: -size * 0.015,
    color: AppColors.ink,
  );

  /// Page title. It is always on a dark banner, so it is white.
  static TextStyle h1(BuildContext context) =>
      _heading(Sizes.fluid(context, 33, 62)).copyWith(color: AppColors.white);

  static TextStyle h2(BuildContext context) =>
      _heading(Sizes.fluid(context, 27, 44));

  static TextStyle get h3 => _heading(22).copyWith(height: 1.3);

  static TextStyle get logoStrip => _heading(22);

  static const TextStyle lead = TextStyle(
    fontFamily: Fonts.body,
    fontSize: 18,
    height: 1.65,
    color: AppColors.inkDim,
  );

  static const TextStyle leadOnDark = TextStyle(
    fontFamily: Fonts.body,
    fontSize: 18,
    height: 1.65,
    color: AppColors.dim,
  );

  static const TextStyle bodyOnDark = TextStyle(
    fontFamily: Fonts.body,
    fontSize: 16,
    height: 1.65,
    color: AppColors.dim,
  );

  static const TextStyle body = TextStyle(
    fontFamily: Fonts.body,
    fontSize: 16,
    height: 1.65,
    color: AppColors.inkDim,
  );

  static const TextStyle bold = TextStyle(
    fontFamily: Fonts.body,
    fontSize: 16,
    height: 1.4,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
  );

  static const TextStyle small = TextStyle(
    fontFamily: Fonts.body,
    fontSize: 14,
    height: 1.5,
    color: AppColors.inkDim,
  );
}
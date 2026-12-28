import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/color_scheme.dart';
import 'package:codenova/utils/fonts.dart';
import 'package:flutter/material.dart';

final ThemeData appTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorScheme: colorScheme,
  fontFamily: Fonts.body,
  scaffoldBackgroundColor: AppColors.background,
  splashFactory: NoSplash.splashFactory,
);
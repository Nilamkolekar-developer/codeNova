import 'package:flutter/material.dart';

/// CodeNova colours: white pages, indigo to magenta banners and
/// the cyan light from the logo.
class AppColors {
  // Main colours
  static const Color indigo = Color(0xFF1B105C);
  static const Color violet = Color(0xFF5B2BE0);
  static const Color magenta = Color(0xFFD81B83);
  static const Color cyan = Color(0xFF35E7F6);

  // Page surfaces
  static const Color background = Color(0xFFFFFFFF);
  static const Color tint = Color(0xFFF5F2FF);
  static const Color line = Color(0xFFE4DFF7);
  static const Color chip = Color(0xFFF1ECFF);
  static const Color field = Color(0xFFFAF8FF);
  static const Color fieldBorder = Color(0xFFA79BD6);
  static const Color shadow = Color(0x1F4A2BC0);
  static const Color error = Color(0xFFC4183C);

  // Text on white
  static const Color ink = indigo;
  static const Color inkDim = Color(0xFF544D7C);

  // Text and lines on dark banners
  static const Color white = Color(0xFFFFFFFF);
  static const Color dim = Color(0xFFE2DCFF);
  static const Color lineOnDark = Color(0x33FFFFFF);
  static const Color chipOnDark = Color(0x1FFFFFFF);

  // Menu, top strip and footer
  static const Color navBar = Color(0xFFFFFFFF);
  static const Color topBar = indigo;
  static const Color footer = Color(0xFF120A42);

  /// Buttons and highlights.
  static const List<Color> beamColors = [violet, magenta];
  static const LinearGradient beam = LinearGradient(colors: beamColors);

  /// Bright heading words on dark banners.
  static const List<Color> glowColors = [Color(0xFF5FF0FF), Color(0xFFFF9BE0)];

  /// Banner behind the top part of every page.
  static const LinearGradient banner = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0, 0.55, 1],
    colors: [Color(0xFF170D55), Color(0xFF3D1AA8), Color(0xFF8A1F9E)],
  );

  /// Panel at the end of a page.
  static const LinearGradient callToAction = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [indigo, violet, magenta],
  );
}
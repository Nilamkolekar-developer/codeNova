import 'package:flutter/material.dart';

class StepModel {
  final String title;
  final String description;

  /// What the client has in hand after this step.
  final String result;
  final IconData icon;

  /// Two colours of the icon box.
  final List<Color> colors;

  const StepModel({
    required this.title,
    required this.description,
    required this.result,
    required this.icon,
    required this.colors,
  });
}

/// Four steps on the Home page. Change them here.
/// Step numbers are set automatically.
class StepData {
  static const String label = 'Only 4 easy steps';
  static const String title = 'How your idea';
  static const String titleGlow = 'becomes an app';
  static const String lead =
      'You don’t need technical knowledge. We explain every step in simple words.';
  static const String step = 'Step';
  static const String youGet = 'You get';
  static const String button = 'Start with step 1';

  static const List<StepModel> steps = [
    StepModel(
      title: 'Tell us your idea',
      description: 'Call or message us. We ask a few simple questions.',
      result: 'Price and time in writing',
      icon: Icons.forum_rounded,
      colors: [Color(0xFF12B5DE), Color(0xFF1D5FD1)],
    ),
    StepModel(
      title: 'See the design',
      description: 'We show how every screen will look. You ask for changes.',
      result: 'A design you like',
      icon: Icons.brush_rounded,
      colors: [Color(0xFF8B5CF6), Color(0xFF5B21C9)],
    ),
    StepModel(
      title: 'Try your app',
      description: 'We build it part by part. You test it on your own phone.',
      result: 'A working app to check',
      icon: Icons.touch_app_rounded,
      colors: [Color(0xFFF0479B), Color(0xFFC01578)],
    ),
    StepModel(
      title: 'Go live',
      description: 'We put it online or in the app store, and stay to help.',
      result: 'Your app, ready for customers',
      icon: Icons.rocket_launch_rounded,
      colors: [Color(0xFFFB8A24), Color(0xFFDC2F1F)],
    ),
  ];
}
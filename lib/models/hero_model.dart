import 'package:flutter/material.dart';

class ProjectStepModel {
  final String title;
  final IconData icon;

  const ProjectStepModel({required this.title, required this.icon});
}

/// Text of the first part of the Home page. Change it here.
class HeroData {
  static const String label = 'Website and app development';

  /// The first line stays. The words below type themselves one by one.
  static const String title = 'We build';
  static const List<String> typingWords = [
    'websites',
    'mobile apps',
    'desktop software',
    'your idea',
  ];

  static const List<String> points = [
    'Written estimate first',
    'Source code is yours',
    'Support after launch',
  ];

  // Moving window on the right
  static const String windowTitle = 'Your project';
  static const List<ProjectStepModel> steps = [
    ProjectStepModel(title: 'Your idea', icon: Icons.lightbulb_rounded),
    ProjectStepModel(title: 'Design', icon: Icons.brush_rounded),
    ProjectStepModel(title: 'Development', icon: Icons.code_rounded),
    ProjectStepModel(title: 'Testing', icon: Icons.phonelink_setup_rounded),
    ProjectStepModel(title: 'Launch', icon: Icons.rocket_launch_rounded),
  ];
  static const String stepDone = 'Done';
  static const String stepActive = 'Working';
  static const String stepNext = 'Next';
  static const String badge = 'One app, every device';
  static const String liveBadge = 'Your app is live';
}
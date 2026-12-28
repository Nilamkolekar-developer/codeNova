import 'package:flutter/material.dart';

class ProcessStepModel {
  final String title;
  final String description;
  final IconData icon;

  const ProcessStepModel({
    required this.title,
    required this.description,
    required this.icon,
  });
}

/// Steps shown on the Services page. Add, remove or change them here.
/// The numbers and the left and right sides are set automatically.
class ProcessData {
  static const String label = 'How we work';
  static const String title = 'Your project,';
  static const String titleGlow = 'step by step';

  static const List<ProcessStepModel> steps = [
    ProcessStepModel(
      title: 'We talk',
      description: 'You tell us your idea, your users and your budget.',
      icon: Icons.forum_rounded,
    ),
    ProcessStepModel(
      title: 'Plan and price',
      description: 'We write the list of features with cost and time.',
      icon: Icons.assignment_rounded,
    ),
    ProcessStepModel(
      title: 'Design',
      description: 'You see every screen and ask for changes before coding.',
      icon: Icons.brush_rounded,
    ),
    ProcessStepModel(
      title: 'Build and test',
      description: 'You try each new version on your own phone or computer.',
      icon: Icons.code_rounded,
    ),
    ProcessStepModel(
      title: 'Launch and support',
      description: 'We put it live, then help with fixes and new features.',
      icon: Icons.rocket_launch_rounded,
    ),
  ];
}
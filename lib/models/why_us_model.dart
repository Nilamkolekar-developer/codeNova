import 'package:flutter/material.dart';

class ReasonModel {
  final String title;
  final String description;
  final IconData icon;

  const ReasonModel({
    required this.title,
    required this.description,
    required this.icon,
  });
}

/// Text of the "Why choose us" section on the Home page. Change it here.
class WhyUsData {
  static const String label = 'Why CodeNova';
  static const String title = 'Why work';
  static const String titleGlow = 'with us';

  static const List<ReasonModel> reasons = [
    ReasonModel(
      title: 'Clear price',
      description: 'You get a written estimate before any work starts.',
      icon: Icons.currency_rupee_rounded,
    ),
    ReasonModel(
      title: 'You see the progress',
      description: 'Try working builds on your own phone while we develop.',
      icon: Icons.visibility_rounded,
    ),
    ReasonModel(
      title: 'One team for everything',
      description: 'Website, mobile app and desktop software from one place.',
      icon: Icons.groups_rounded,
    ),
    ReasonModel(
      title: 'Right technology',
      description:
          'Flutter, Kotlin, React or React Native, chosen for your need.',
      icon: Icons.code_rounded,
    ),
    ReasonModel(
      title: 'You own it',
      description: 'Source code, designs and store accounts are in your name.',
      icon: Icons.verified_user_rounded,
    ),
    ReasonModel(
      title: 'Support after launch',
      description: 'We stay for fixes, updates and new features.',
      icon: Icons.support_agent_rounded,
    ),
  ];
}
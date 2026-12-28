import 'package:flutter/material.dart';

class ValueModel {
  final String title;
  final String description;
  final IconData icon;

  const ValueModel({
    required this.title,
    required this.description,
    required this.icon,
  });
}

/// Vision, mission and values shown on the About page.
// TODO: this is sample text. Put your own text before you go live.
class CompanyData {
  static const String title = 'What';
  static const String titleGlow = 'drives us';

  static const ValueModel vision = ValueModel(
    title: 'Our vision',
    description:
        'A future where every business, small or large, can have software that is simple to use and good to look at.',
    icon: Icons.visibility_rounded,
  );

  static const ValueModel mission = ValueModel(
    title: 'Our mission',
    description:
        'To turn ideas into reliable websites, apps and software, with clear communication from the first call to long after launch.',
    icon: Icons.flag_rounded,
  );

  static const String valuesTitle = 'Our';
  static const String valuesTitleGlow = 'values';

  static const List<ValueModel> values = [
    ValueModel(
      title: 'Honesty',
      description: 'We say what is possible, what it costs and what it needs.',
      icon: Icons.handshake_rounded,
    ),
    ValueModel(
      title: 'Quality',
      description: 'We test on real devices and care about small details.',
      icon: Icons.verified_rounded,
    ),
    ValueModel(
      title: 'Simplicity',
      description: 'If a screen needs explaining, we design it again.',
      icon: Icons.lightbulb_rounded,
    ),
    ValueModel(
      title: 'Learning',
      description: 'We keep learning, so your product stays modern.',
      icon: Icons.trending_up_rounded,
    ),
  ];
}
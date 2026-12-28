import 'package:flutter/material.dart';

/// One choice of "What do you need?" on the Contact page.
class NeedModel {
  final String title;
  final IconData icon;

  const NeedModel({required this.title, required this.icon});

  static const List<NeedModel> all = [
    NeedModel(title: 'Website', icon: Icons.language_rounded),
    NeedModel(title: 'Mobile app', icon: Icons.smartphone_rounded),
    NeedModel(title: 'Desktop software', icon: Icons.desktop_windows_rounded),
    NeedModel(title: 'UI/UX design', icon: Icons.brush_rounded),
    NeedModel(title: 'Fix or improve my app', icon: Icons.build_rounded),
    NeedModel(title: 'Not sure yet', icon: Icons.help_outline_rounded),
  ];
}
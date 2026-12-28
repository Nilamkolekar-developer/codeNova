import 'package:flutter/material.dart';

class StudentProgramModel {
  final String title;
  final String description;
  final IconData icon;

  const StudentProgramModel({
    required this.title,
    required this.description,
    required this.icon,
  });
}

/// Text of the "For students and freshers" section. Change it here.
// TODO: sample text. Keep only the programs that CodeNova really offers.
class StudentData {
  static const String label = 'For students and freshers';
  static const String title = 'Learn by making';
  static const String titleGlow = 'real apps';
  static const String lead =
      'Books teach the basics. Here you write code, solve real problems and get help from working developers.';

  static const List<StudentProgramModel> programs = [
    StudentProgramModel(
      title: 'Project guidance',
      description: 'Help to plan, build and explain your final year project.',
      icon: Icons.menu_book_rounded,
    ),
    StudentProgramModel(
      title: 'Internship',
      description: 'Work with our developers and learn how a team works.',
      icon: Icons.work_outline_rounded,
    ),
    StudentProgramModel(
      title: 'App development training',
      description: 'Flutter, Kotlin, React and React Native from the basics.',
      icon: Icons.school_rounded,
    ),
  ];

  static const String button = 'Enquire now';

  /// Picture inside assets/images/. Change the name to use your own photo.
  static const String image = 'students.webp';
  static const String badge = 'Learn by doing';
}
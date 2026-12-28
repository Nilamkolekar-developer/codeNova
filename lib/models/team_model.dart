import 'package:flutter/material.dart';

class TeamModel {
  final String name;
  final String role;
  final String about;
  final List<String> skills;

  /// Shown when there is no photo.
  final IconData icon;

  /// Photo file name inside assets/images/, for example 'team_nilam.jpg'.
  final String photo;

  /// Full LinkedIn link. Leave empty to hide the button.
  final String linkedIn;

  const TeamModel({
    required this.name,
    required this.role,
    required this.about,
    required this.skills,
    required this.icon,
    this.photo = '',
    this.linkedIn = '',
  });
}

/// Founder shown on the About page.
/// If you add more people later, they show as cards in a row.
/// If the list is empty, the section is hidden.
class TeamData {
  static const String title = 'Meet the';
  static const String titleGlow = 'founder';

  // TODO: this is a sample entry. Put the real name and text here.
  static const List<TeamModel> members = [
    TeamModel(
      name: 'Nilam Kolekar',
      role: 'Founder, CodeNova',
      about:
          'Talks with every client, plans the work and stays with the project from the first idea until the app is live. Your questions go directly to the person responsible for your project.',
      skills: ['Flutter', 'Kotlin', 'React', 'React Native'],
      icon: Icons.person_rounded,
    ),
  ];
}
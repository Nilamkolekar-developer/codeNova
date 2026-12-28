import 'package:flutter/material.dart';

class ServiceModel {
  final String title;
  final String description;
  final String image;
  final Color glow;
  final List<String> points;

  const ServiceModel({
    required this.title,
    required this.description,
    required this.image,
    required this.glow,
    required this.points,
  });
}

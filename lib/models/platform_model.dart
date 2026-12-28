import 'package:codenova/utils/app_enums.dart';
import 'package:flutter/material.dart';

class PlatformModel {
  final AppPlatform type;
  final String name;
  final IconData icon;

  /// One simple line about this platform.
  final String summary;
  final String goodFor;
  final String howToGet;
  final String builtWith;

  const PlatformModel({
    required this.type,
    required this.name,
    required this.icon,
    required this.summary,
    required this.goodFor,
    required this.howToGet,
    required this.builtWith,
  });

  bool get isPhone => type == AppPlatform.android || type == AppPlatform.ios;
}
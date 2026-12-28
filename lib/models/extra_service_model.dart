import 'package:flutter/material.dart';

class ExtraServiceModel {
  final String title;
  final String description;
  final IconData icon;

  const ExtraServiceModel({
    required this.title,
    required this.description,
    required this.icon,
  });
}

/// Small services shown below the main ones on the Services page.
// TODO: sample list. Delete the block of any service you do not offer.
class ExtraServiceData {
  static const String label = 'And more';
  static const String title = 'We also';
  static const String titleGlow = 'help with';
  static const String lead =
      'Smaller jobs you can take alone or together with your project.';

  static const List<ExtraServiceModel> services = [
    ExtraServiceModel(
      title: 'Online store',
      description: 'Products, cart, payment and orders in one place.',
      icon: Icons.shopping_cart_rounded,
    ),
    ExtraServiceModel(
      title: 'New look for old website',
      description: 'We make your old site modern, fast and easy on a phone.',
      icon: Icons.autorenew_rounded,
    ),
    ExtraServiceModel(
      title: 'Payment and SMS setup',
      description: 'UPI, cards, SMS, email and WhatsApp messages in your app.',
      icon: Icons.electrical_services_rounded,
    ),
    ExtraServiceModel(
      title: 'Hosting and domain',
      description: 'We put your website online and connect your domain name.',
      icon: Icons.cloud_rounded,
    ),
    ExtraServiceModel(
      title: 'Database work',
      description: 'Safe storage, backup and moving data from old software.',
      icon: Icons.storage_rounded,
    ),
    ExtraServiceModel(
      title: 'Automatic work',
      description: 'Reports, reminders and daily tasks that run by themselves.',
      icon: Icons.settings_suggest_rounded,
    ),
    ExtraServiceModel(
      title: 'Device connection',
      description: 'Connect your app to Bluetooth, USB and other machines.',
      icon: Icons.bluetooth_rounded,
    ),
    ExtraServiceModel(
      title: 'Internship',
      description: 'Students and freshers learn by working with our team.',
      icon: Icons.work_rounded,
    ),
  ];
}
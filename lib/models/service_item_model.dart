import 'package:flutter/material.dart';

enum ServiceCategory {
  development('Development'),
  business('For business'),
  students('Students and training'),
  support('Support');

  final String title;

  const ServiceCategory(this.title);
}

class ServiceItemModel {
  final String title;
  final String description;
  final IconData icon;

  /// Two colours of the icon box.
  final List<Color> colors;
  final ServiceCategory category;

  /// Shown when the visitor opens "What's included".
  final List<String> included;

  /// Put false to hide a service that you do not offer.
  final bool isOffered;

  const ServiceItemModel({
    required this.title,
    required this.description,
    required this.icon,
    required this.colors,
    required this.category,
    required this.included,
    this.isOffered = true,
  });
}

/// Services shown on the Services page. Change, add or hide them here.
class ServiceData {
  static const String label = 'What we offer';
  static const String title = 'Choose what';
  static const String titleGlow = 'you need';
  static const String lead =
      'Select a group, then open a card to see what you get.';
  static const String all = 'All services';
  static const String included = 'What’s included';
  static const String enquire = 'Enquire';

  static List<ServiceItemModel> get offered => [
    for (final ServiceItemModel service in _services)
      if (service.isOffered) service,
  ];

  static const List<ServiceItemModel> _services = [
    ServiceItemModel(
      title: 'Websites and web apps',
      description:
          'Company websites, online stores, booking systems and dashboards that work well on phone and computer.',
      icon: Icons.language_rounded,
      colors: [Color(0xFFF0479B), Color(0xFFC01578)],
      category: ServiceCategory.development,
      included: [
        'Design for phone and computer',
        'Admin panel to change content',
        'Contact form and WhatsApp link',
        'Hosting and domain setup',
      ],
    ),
    ServiceItemModel(
      title: 'Mobile apps',
      description:
          'Android and iOS apps for your customers or your staff, built with Flutter, Kotlin or React Native.',
      icon: Icons.smartphone_rounded,
      colors: [Color(0xFF8B5CF6), Color(0xFF5B21C9)],
      category: ServiceCategory.development,
      included: [
        'Login, payments and maps',
        'Push notifications',
        'Works without internet when needed',
        'Google Play and App Store release',
      ],
    ),
    ServiceItemModel(
      title: 'Desktop software',
      description:
          'Windows and macOS software for offices, shops and factories, with support for printers and USB devices.',
      icon: Icons.desktop_windows_rounded,
      colors: [Color(0xFF12B5DE), Color(0xFF1D5FD1)],
      category: ServiceCategory.development,
      included: [
        'USB, serial and printer connection',
        'Data saved on your computer',
        'Easy setup file',
        'Updates without reinstalling',
      ],
    ),
    ServiceItemModel(
      title: 'UI/UX design',
      description:
          'Clean screens that people understand the first time. For a new app, or to improve your old one.',
      icon: Icons.palette_rounded,
      colors: [Color(0xFFFF5A6E), Color(0xFFC2184E)],
      category: ServiceCategory.development,
      included: [
        'Screen flow and wireframes',
        'Clickable sample before coding',
        'Colours and fonts for your brand',
        'Light and dark theme',
      ],
    ),
    // TODO: check the next five services. Put isOffered: false to hide one.
    ServiceItemModel(
      title: 'Business software and ERP',
      description:
          'One system for billing, stock, staff and reports, made for the way your business already works.',
      icon: Icons.inventory_2_rounded,
      colors: [Color(0xFF3F83F8), Color(0xFF3730B8)],
      category: ServiceCategory.business,
      included: [
        'Billing and stock',
        'Staff login with different rights',
        'Daily and monthly reports',
        'Training for your staff',
      ],
    ),
    ServiceItemModel(
      title: 'AI features',
      description:
          'Add a chatbot, smart search or automatic reports to your website or app.',
      icon: Icons.auto_awesome_rounded,
      colors: [Color(0xFFD946EF), Color(0xFF7E22CE)],
      category: ServiceCategory.business,
      included: [
        'Chatbot for customer questions',
        'Reading text from documents',
        'Smart suggestions',
        'Connection to AI services',
      ],
    ),
    ServiceItemModel(
      title: 'Digital marketing and SEO',
      description:
          'Help people find your business on Google and social media after your website is ready.',
      icon: Icons.trending_up_rounded,
      colors: [Color(0xFFFB8A24), Color(0xFFDC2F1F)],
      category: ServiceCategory.business,
      included: [
        'Google Business profile',
        'Search-friendly page text',
        'Social media posts',
        'Monthly report',
      ],
    ),
    ServiceItemModel(
      title: 'App development training',
      description:
          'Learn Flutter, Kotlin, React and React Native from the basics by making real apps.',
      icon: Icons.school_rounded,
      colors: [Color(0xFF14B88A), Color(0xFF0B7566)],
      category: ServiceCategory.students,
      included: [
        'Basics to advanced topics',
        'Practice in every class',
        'One complete app of your own',
        'Help with resume and interview',
      ],
    ),
    ServiceItemModel(
      title: 'Student project guidance',
      description:
          'Support for diploma and engineering students to plan, build and explain their own project.',
      icon: Icons.menu_book_rounded,
      colors: [Color(0xFFF6A609), Color(0xFFDB5A0B)],
      category: ServiceCategory.students,
      included: [
        'Help to choose a topic',
        'Weekly guidance',
        'Code review',
        'Practice for presentation',
      ],
    ),
    ServiceItemModel(
      title: 'Maintenance and support',
      description:
          'We keep your website or app working well after launch, with fixes, updates and new features.',
      icon: Icons.build_rounded,
      colors: [Color(0xFF5B6B8C), Color(0xFF27324A)],
      category: ServiceCategory.support,
      included: [
        'Bug fixes',
        'Android, iOS and browser updates',
        'Speed improvement',
        'New features when you need them',
      ],
    ),
  ];
}
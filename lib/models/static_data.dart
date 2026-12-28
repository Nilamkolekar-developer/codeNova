import 'package:codenova/models/info_model.dart';
import 'package:codenova/models/platform_model.dart';
import 'package:codenova/models/service_model.dart';
import 'package:codenova/models/tech_support_model.dart';
import 'package:codenova/utils/app_assets.dart';
import 'package:codenova/utils/app_enums.dart';
import 'package:flutter/material.dart';

/// Website content. Change text here, the pages update by themselves.
class StaticData {
  static const List<PlatformModel> platforms = [
    PlatformModel(
      type: AppPlatform.android,
      name: 'Android',
      icon: Icons.android_rounded,
      summary: 'An app for Android phones and tablets.',
      goodFor: 'Reaching the most people. Most phones in India use Android.',
      howToGet: 'They download it from Google Play.',
      builtWith: 'Kotlin, Flutter or React Native',
    ),
    PlatformModel(
      type: AppPlatform.ios,
      name: 'iOS',
      icon: Icons.phone_iphone_rounded,
      summary: 'An app for iPhone and iPad.',
      goodFor: 'Customers who use an iPhone or iPad.',
      howToGet: 'They download it from the App Store.',
      builtWith: 'Flutter or React Native',
    ),
    PlatformModel(
      type: AppPlatform.web,
      name: 'Web',
      icon: Icons.language_rounded,
      summary: 'A website that opens on any phone or computer.',
      goodFor: 'People who don’t want to install anything.',
      howToGet: 'You share a link and it opens in the browser.',
      builtWith: 'React or Flutter',
    ),
    PlatformModel(
      type: AppPlatform.windows,
      name: 'Windows',
      icon: Icons.desktop_windows_rounded,
      summary: 'Software for office, shop and factory computers.',
      goodFor: 'Billing, stock, printers and USB devices.',
      howToGet: 'They install it from a setup file or the Microsoft Store.',
      builtWith: 'Flutter',
    ),
    PlatformModel(
      type: AppPlatform.macos,
      name: 'macOS',
      icon: Icons.laptop_mac_rounded,
      summary: 'Software for Mac computers.',
      goodFor: 'Offices and studios that work on a Mac.',
      howToGet: 'They install it from a download or the Mac App Store.',
      builtWith: 'Flutter',
    ),
  ];

  static const List<String> marquee = [
    'Websites',
    'Android apps',
    'iOS apps',
    'Web apps',
    'Windows software',
    'macOS software',
    'UI and UX design',
    'API integration',
    'App support',
  ];

  static const List<InfoModel> technologies = [
    InfoModel(
      title: 'React',
      description:
          'Fast websites, customer portals and admin dashboards that open in any browser.',
      image: AppAssets.techReact,
    ),
    InfoModel(
      title: 'React Native',
      description:
          'iPhone and Android apps from one codebase. A good fit when you already have a React website.',
      image: AppAssets.techReactNative,
    ),
    InfoModel(
      title: 'Flutter',
      description:
          'Websites, mobile apps and Windows or macOS software from one codebase, with the same look on all of them.',
      image: AppAssets.techFlutter,
    ),
    InfoModel(
      title: 'Kotlin',
      description:
          'Fully native Android apps, for when speed, Bluetooth, sensors or background work matter most.',
      image: AppAssets.techKotlin,
    ),
  ];

  static const List<InfoModel> steps = [
    InfoModel(
      title: 'Plan',
      description:
          'We agree on the users, features and platforms, then give you a written estimate.',
    ),
    InfoModel(
      title: 'Design',
      description:
          'You review every screen as a clickable prototype before coding starts.',
    ),
    InfoModel(
      title: 'Build and test',
      description:
          'We develop in short stages. You try each build on a real device.',
    ),
    InfoModel(
      title: 'Launch and support',
      description:
          'We publish the app, then handle updates, fixes and new features.',
    ),
  ];

  static const List<ServiceModel> services = [
    ServiceModel(
      title: 'Mobile apps',
      description:
          'Android and iOS apps for customers, field staff or internal teams. Native Kotlin or cross-platform, whichever suits the job.',
      image: AppAssets.serviceMobile,
      glow: Color(0xFF1FB6E0),
      points: [
        'Login, payments and maps',
        'Offline use and sync',
        'Push notifications',
        'Bluetooth and device features',
      ],
    ),
    ServiceModel(
      title: 'Websites and web apps',
      description:
          'Company websites, online stores, booking systems, portals and dashboards, built with React or Flutter.',
      image: AppAssets.serviceWeb,
      glow: Color(0xFF6A5CFF),
      points: [
        'Company websites',
        'Admin panels and reports',
        'Works on phone and desktop',
        'API integration',
      ],
    ),
    ServiceModel(
      title: 'Desktop software',
      description:
          'Windows and macOS applications for offices, shops and factories where a browser isn’t enough.',
      image: AppAssets.serviceDesktop,
      glow: Color(0xFFD44FD0),
      points: [
        'USB, serial and printers',
        'Local data storage',
        'Installers and auto-update',
        'Shared code with mobile',
      ],
    ),
    ServiceModel(
      title: 'UI and UX design',
      description:
          'Screens people understand the first time. We can design your new app or rework one that confuses users.',
      image: AppAssets.serviceDesign,
      glow: Color(0xFF8F4DFF),
      points: [
        'User flows and wireframes',
        'Clickable prototypes',
        'Design system for your brand',
        'Light and dark themes',
      ],
    ),
    ServiceModel(
      title: 'Support and improvement',
      description:
          'Apps need care after launch. We keep yours working as phones, browsers and store rules change.',
      image: AppAssets.serviceSupport,
      glow: Color(0xFF18B8C8),
      points: [
        'Bug fixes and monitoring',
        'OS and store updates',
        'Speed improvements',
        'New features',
      ],
    ),
  ];

  static const List<TechSupportModel> techSupport = [
    TechSupportModel(
      name: 'React',
      support: [
        SupportLevel.none,
        SupportLevel.none,
        SupportLevel.usual,
        SupportLevel.none,
        SupportLevel.none,
      ],
    ),
    TechSupportModel(
      name: 'React Native',
      support: [
        SupportLevel.usual,
        SupportLevel.usual,
        SupportLevel.possible,
        SupportLevel.possible,
        SupportLevel.possible,
      ],
    ),
    TechSupportModel(
      name: 'Flutter',
      support: [
        SupportLevel.usual,
        SupportLevel.usual,
        SupportLevel.usual,
        SupportLevel.usual,
        SupportLevel.usual,
      ],
    ),
    TechSupportModel(
      name: 'Kotlin',
      support: [
        SupportLevel.usual,
        SupportLevel.possible,
        SupportLevel.possible,
        SupportLevel.possible,
        SupportLevel.possible,
      ],
    ),
  ];

  static const List<InfoModel> faqs = [
    InfoModel(
      title: 'How much does an app cost?',
      description:
          'It depends on the number of screens, platforms and connected systems. After a first call we send a written estimate broken down by feature, so you can decide what goes in the first version.',
    ),
    InfoModel(
      title: 'Should I build for Android, iOS or both?',
      description:
          'Start where your customers are. If you need both, Flutter or React Native shares most of the code between them, which usually costs less than two separate native apps.',
    ),
    InfoModel(
      title: 'Can you work on an app that already exists?',
      description:
          'Yes. We begin with a review of the code, then tell you what can stay, what needs fixing and whether a rebuild makes sense.',
    ),
    InfoModel(
      title: 'Do you publish the app to the stores?',
      description:
          'Yes. We prepare the listing, screenshots and builds for Google Play, the App Store and the Microsoft Store. The store accounts are registered in your name.',
    ),
    InfoModel(
      title: 'What do I need before contacting you?',
      description:
          'Only the problem you want to solve. Sketches, a feature list or links to apps you like are useful, but not required.',
    ),
  ];

  static const List<InfoModel> logoMeaning = [
    InfoModel(
      title: 'The brackets are code',
      description:
          'Clean, documented code is the part you can’t see but will depend on for years.',
      image: AppAssets.logoBrackets,
    ),
    InfoModel(
      title: 'The star is a nova',
      description:
          'A nova is a star that suddenly shines much brighter. That is what a launch should do for your idea.',
      image: AppAssets.logoStar,
    ),
    InfoModel(
      title: 'The ribbon is one team',
      description:
          'One continuous band around everything: design, development, testing and support.',
      image: AppAssets.logoRibbon,
    ),
  ];

  static const List<InfoModel> promises = [
    InfoModel(
      title: 'You see progress early',
      description:
          'You get working builds to try on your own device during development, not only at the end.',
    ),
    InfoModel(
      title: 'We say when something isn’t worth building',
      description:
          'If a feature adds cost without helping your users, we tell you before you pay for it.',
    ),
    InfoModel(
      title: 'Plain language',
      description:
          'Estimates, updates and problems are explained without jargon, so you can make the decisions.',
    ),
    InfoModel(
      title: 'The app belongs to you',
      description:
          'Source code, design files and store accounts are handed over in your name.',
    ),
  ];
}
import 'package:flutter/material.dart';

class FaqModel {
  final String question;
  final String answer;
  final IconData icon;

  const FaqModel({
    required this.question,
    required this.answer,
    required this.icon,
  });
}

/// Questions on the Services page. Change, add or remove them here.
class FaqData {
  static const String label = 'Questions';
  static const String title = 'Have a';
  static const String titleGlow = 'question?';
  static const String lead =
      'Tap a question to see the answer. These are the things most people want to know first.';

  static const String helpTitle = 'Didn’t find your answer?';
  static const String helpText = 'Ask us directly. No form needed.';
  static const String whatsApp = 'Ask on WhatsApp';
  static const String call = 'Call us';
  static const String whatsAppMessage = 'Hello CodeNova, I have a question.';

  static const List<FaqModel> faqs = [
    FaqModel(
      question: 'How much will it cost?',
      answer:
          'It depends on what you need. A small website costs less than an app with login and payment. Tell us your idea and we give you the price in writing before any work starts.',
      icon: Icons.currency_rupee_rounded,
    ),
    FaqModel(
      question: 'How long will it take?',
      answer:
          'A small website is quick. A bigger app takes longer. We write the expected time in your estimate, and you see the progress while we work.',
      icon: Icons.schedule_rounded,
    ),
    FaqModel(
      question: 'Do I need an Android app, an iPhone app or both?',
      answer:
          'Start with the phone most of your customers use. If you need both, we can make them together, which usually costs less than two separate apps.',
      icon: Icons.smartphone_rounded,
    ),
    FaqModel(
      question: 'I already have an app or website. Can you improve it?',
      answer:
          'Yes. We check it first, then tell you what is good, what needs fixing and if a new one is really needed.',
      icon: Icons.build_rounded,
    ),
    FaqModel(
      question: 'Will you put my app on the Play Store and App Store?',
      answer:
          'Yes. We prepare everything and upload it for you. The store account stays in your name.',
      icon: Icons.storefront_rounded,
    ),
    FaqModel(
      question: 'What should I send you first?',
      answer:
          'Only your idea, in simple words. A photo of a drawing or the name of an app you like also helps, but it is not required.',
      icon: Icons.lightbulb_rounded,
    ),
  ];
}
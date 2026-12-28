import 'package:codenova/models/static_data.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/utils/strings.dart';
import 'package:codenova/views/screens/home/hero_section.dart';
import 'package:codenova/views/screens/home/platform_section.dart';
import 'package:codenova/views/screens/home/steps_section.dart';
import 'package:codenova/views/screens/home/technology_section.dart';
import 'package:codenova/views/screens/home/why_us_section.dart';
import 'package:codenova/views/widget/call_to_action.dart';
import 'package:codenova/views/widget/impact_section.dart';
import 'package:codenova/views/widget/marquee_strip.dart';
import 'package:codenova/views/widget/site_page.dart';
import 'package:codenova/views/widget/student_section.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SitePage(
      currentRoute: Routes.homeScreen,
      sections: [
        HeroSection(),
        MarqueeStrip(words: StaticData.marquee),
        PlatformSection(),
        ImpactSection(),
        TechnologySection(),
        StepsSection(),
        WhyUsSection(),
        StudentSection(),
        CallToAction(
          title: Strings.homeCta,
          description: Strings.homeCtaText,
          buttonTitle: Strings.homeCtaButton,
        ),
      ],
    );
  }
}

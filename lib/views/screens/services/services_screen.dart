import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/utils/strings.dart';
import 'package:codenova/views/screens/services/extra_services_section.dart';
import 'package:codenova/views/screens/services/faq_section.dart';
import 'package:codenova/views/screens/services/process_section.dart';
import 'package:codenova/views/screens/services/services_list_section.dart';
import 'package:codenova/views/screens/services/tech_table_section.dart';
import 'package:codenova/views/widget/call_to_action.dart';
import 'package:codenova/views/widget/site_page.dart';
import 'package:flutter/material.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SitePage(
      currentRoute: Routes.servicesScreen,
      sections: [
        ServicesListSection(),
        ExtraServicesSection(),
        ProcessSection(),

        TechTableSection(),
        FaqSection(),
        CallToAction(
          title: Strings.servicesCta,
          description: Strings.servicesCtaText,
          buttonTitle: Strings.servicesCtaButton,
        ),
      ],
    );
  }
}

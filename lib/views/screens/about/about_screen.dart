import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/responsive_grid.dart';
import 'package:codenova/common_widgets/two_columns.dart';
import 'package:codenova/models/static_data.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_assets.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/sizes.dart';
import 'package:codenova/utils/strings.dart';
import 'package:codenova/views/screens/about/team_section.dart';
import 'package:codenova/views/screens/about/vision_section.dart';
import 'package:codenova/views/widget/call_to_action.dart';
import 'package:codenova/views/widget/impact_section.dart';
import 'package:codenova/views/widget/info_card.dart';
import 'package:codenova/views/widget/site_page.dart';
import 'package:codenova/views/widget/who_we_are_section.dart';
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SitePage(
      currentRoute: Routes.aboutScreen,
      sections: [
        _IntroSection(),
        WhoWeAreSection(),
        VisionSection(),
        ImpactSection(),
        TeamSection(),
        _LogoMeaningSection(),
        _PromiseSection(),
        CallToAction(
          title: Strings.aboutCta,
          description: Strings.aboutCtaText,
          buttonTitle: Strings.aboutCtaButton,
        ),
      ],
    );
  }
}

class _IntroSection extends StatelessWidget {
  const _IntroSection();

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveHelper.isMobile(context);

    return PageSection(
      style: SectionStyle.banner,
      top: Sizes.pageTop + 10,
      child: TwoColumns(
        isStacked: isMobile,
        leftFlex: 6,
        rightFlex: 5,
        left: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GradientTitle(
              title: Strings.aboutTitle,
              glowTitle: Strings.aboutTitleGlow,
              style: TextStyles.h1(context),
              isOnDark: true,
            ),
            const SizedBox(height: 20),
            const Text(Strings.aboutLead, style: TextStyles.leadOnDark),
            const SizedBox(height: 16),
            const Text(Strings.aboutText, style: TextStyles.bodyOnDark),
          ],
        ),
        right: Center(
          heightFactor: 1,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                stops: [0, 0.6, 1],
                colors: [
                  Color(0xE6190C5C),
                  Color(0x992A1290),
                  Color(0x002A1290),
                ],
              ),
            ),
            child: Image.asset(
              AppAssets.logoMark,
              width: isMobile ? 270 : 470,
              filterQuality: FilterQuality.medium,
              excludeFromSemantics: true,
            ),
          ),
        ),
      ),
    );
  }
}

class _LogoMeaningSection extends StatelessWidget {
  const _LogoMeaningSection();

  @override
  Widget build(BuildContext context) {
    return PageSection(
      style: SectionStyle.tint,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientTitle(
            title: Strings.logoTitle,
            glowTitle: Strings.logoTitleGlow,
            style: TextStyles.h2(context),
          ),
          const SizedBox(height: 40),
          ResponsiveGrid(
            rowSizes: [ResponsiveHelper.isMobile(context) ? 1 : 3],
            children: [
              for (final meaning in StaticData.logoMeaning)
                InfoCard(info: meaning, imageHeight: 100),
            ],
          ),
        ],
      ),
    );
  }
}

class _PromiseSection extends StatelessWidget {
  const _PromiseSection();

  @override
  Widget build(BuildContext context) {
    return PageSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientTitle(
            title: Strings.promiseTitle,
            glowTitle: Strings.promiseTitleGlow,
            style: TextStyles.h2(context),
          ),
          const SizedBox(height: 40),
          ResponsiveGrid(
            rowSizes: [ResponsiveHelper.isMobile(context) ? 1 : 2],
            children: [
              for (final promise in StaticData.promises)
                InfoCard(info: promise),
            ],
          ),
        ],
      ),
    );
  }
}
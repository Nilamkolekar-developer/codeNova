import 'package:codenova/common_widgets/glass_card.dart';
import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_banner.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/responsive_grid.dart';
import 'package:codenova/common_widgets/two_columns.dart';
import 'package:codenova/logic/controller/contact_controller.dart';
import 'package:codenova/models/contact_info_model.dart';
import 'package:codenova/models/info_model.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/sizes.dart';
import 'package:codenova/utils/strings.dart';
import 'package:codenova/views/screens/contact/contact_actions.dart';
import 'package:codenova/views/screens/contact/contact_side.dart';
import 'package:codenova/views/screens/contact/enquiry_form.dart';
import 'package:codenova/views/screens/contact/enquiry_ready.dart';
import 'package:codenova/views/widget/info_card.dart';
import 'package:codenova/views/widget/site_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContactScreen extends GetView<ContactController> {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SitePage(
      currentRoute: Routes.contactScreen,
      sections: [
        const PageBanner(
          label: ContactInfoData.label,
          title: Strings.contactTitle,
          glowTitle: Strings.contactTitleGlow,
          lead: Strings.contactLead,
          bottom: 56,
        ),
        const ContactActions(),
        PageSection(
          top: 64,
          child: TwoColumns(
            isStacked: !ResponsiveHelper.isDesktop(context),
            leftFlex: 13,
            rightFlex: 7,
            gap: 32,
            alignment: CrossAxisAlignment.start,
            left: GlassCard(
              hasHover: false,
              padding: EdgeInsets.all(Sizes.fluid(context, 20, 40)),
              child: Obx(
                () => controller.openedWith.value == null
                    ? const EnquiryForm()
                    : const EnquiryReady(),
              ),
            ),
            right: const ContactSide(),
          ),
        ),
        const _NextStepsSection(),
      ],
    );
  }
}

/// Tells the visitor what happens after the message is sent.
class _NextStepsSection extends StatelessWidget {
  const _NextStepsSection();

  @override
  Widget build(BuildContext context) {
    return PageSection(
      style: SectionStyle.tint,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientTitle(
            title: Strings.nextTitle,
            glowTitle: Strings.nextTitleGlow,
            style: TextStyles.h2(context),
          ),
          const SizedBox(height: 36),
          ResponsiveGrid(
            rowSizes: [ResponsiveHelper.isMobile(context) ? 1 : 3],
            children: const [
              InfoCard(
                info: InfoModel(
                  title: Strings.nextOne,
                  description: Strings.nextOneText,
                ),
              ),
              InfoCard(
                info: InfoModel(
                  title: Strings.nextTwo,
                  description: Strings.nextTwoText,
                ),
              ),
              InfoCard(
                info: InfoModel(
                  title: Strings.nextThree,
                  description: Strings.nextThreeText,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/responsive_grid.dart';
import 'package:codenova/models/static_data.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/strings.dart';
import 'package:codenova/views/widget/info_card.dart';
import 'package:flutter/material.dart';

class TechnologySection extends StatelessWidget {
  const TechnologySection({super.key});

  @override
  Widget build(BuildContext context) {
    final int columns = ResponsiveHelper.value(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 4,
    );

    return PageSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientTitle(
            title: Strings.techTitle,
            glowTitle: Strings.techTitleGlow,
            style: TextStyles.h2(context),
          ),
          const SizedBox(height: 18),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: const Text(Strings.techLead, style: TextStyles.lead),
          ),
          const SizedBox(height: 40),
          ResponsiveGrid(
            rowSizes: [columns],
            children: [
              for (final technology in StaticData.technologies)
                InfoCard(info: technology),
            ],
          ),
        ],
      ),
    );
  }
}

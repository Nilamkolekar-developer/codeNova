import 'package:codenova/common_widgets/buttons.dart';
import 'package:codenova/common_widgets/choice_pill.dart';
import 'package:codenova/common_widgets/glass_card.dart';
import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/two_columns.dart';
import 'package:codenova/logic/controller/home_controller.dart';
import 'package:codenova/models/platform_model.dart';
import 'package:codenova/models/static_data.dart';
import 'package:codenova/routes/app_navigator.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/strings.dart';
import 'package:codenova/views/widget/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlatformSection extends GetView<HomeController> {
  const PlatformSection({super.key});

  @override
  Widget build(BuildContext context) {
    return PageSection(
      style: SectionStyle.tint,
      child: TwoColumns(
        isStacked: !ResponsiveHelper.isDesktop(context),
        leftFlex: 9,
        rightFlex: 11,
        left: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GradientTitle(
              title: Strings.platformTitle,
              glowTitle: Strings.platformTitleGlow,
              style: TextStyles.h2(context),
            ),
            const SizedBox(height: 18),
            const Text(Strings.platformLead, style: TextStyles.lead),
            const SizedBox(height: 26),
            Obx(() {
              final PlatformModel selected = controller.selectedPlatform.value;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final PlatformModel platform in StaticData.platforms)
                        ChoicePill(
                          title: platform.name,
                          icon: platform.icon,
                          isSelected: platform.type == selected.type,
                          onTap: () => controller.selectPlatform(platform),
                        ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  _DetailCard(platform: selected),
                  const SizedBox(height: 24),
                  AppButton(
                    title: '${Strings.startWith} ${selected.name}',
                    icon: Icons.arrow_forward_rounded,
                    onTap: () => AppNavigator.open(Routes.contactScreen),
                  ),
                ],
              );
            }),
          ],
        ),
        right: Column(
          children: [
            Obx(
              () => DevicePreview(platform: controller.selectedPlatform.value),
            ),
            const SizedBox(height: 10),
            const Text(
              Strings.sampleApp,
              style: TextStyles.small,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// White card with simple answers about the selected platform.
class _DetailCard extends StatelessWidget {
  final PlatformModel platform;

  const _DetailCard({required this.platform});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      hasHover: false,
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(platform.summary, style: TextStyles.h3.copyWith(fontSize: 19)),
          const SizedBox(height: 14),
          _DetailRow(
            icon: Icons.groups_rounded,
            title: Strings.goodFor,
            text: platform.goodFor,
          ),
          _DetailRow(
            icon: Icons.download_rounded,
            title: Strings.howToGet,
            text: platform.howToGet,
          ),
          _DetailRow(
            icon: Icons.code_rounded,
            title: Strings.builtWith,
            text: platform.builtWith,
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  const _DetailRow({
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.chip,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, size: 22, color: AppColors.violet),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyles.small),
                Text(
                  text,
                  style: TextStyles.body.copyWith(
                    height: 1.4,
                    color: AppColors.ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
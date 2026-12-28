import 'package:codenova/common_widgets/buttons.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/two_columns.dart';
import 'package:codenova/common_widgets/typing_text.dart';
import 'package:codenova/models/hero_model.dart';
import 'package:codenova/routes/app_navigator.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/sizes.dart';
import 'package:codenova/utils/strings.dart';
import 'package:codenova/views/widget/project_window.dart';
import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = ResponsiveHelper.isDesktop(context);

    return PageSection(
      style: SectionStyle.banner,
      top: isDesktop ? Sizes.pageTop + 16 : Sizes.pageTop - 10,
      bottom: 64,
      child: TwoColumns(
        isStacked: !isDesktop,
        leftFlex: 11,
        rightFlex: 9,
        left: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _Label(),
            const SizedBox(height: 22),
            Semantics(
              header: true,
              label: '${HeroData.title} ${HeroData.typingWords.join(', ')}',
              child: ExcludeSemantics(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(HeroData.title, style: TextStyles.h1(context)),
                    TypingText(
                      words: HeroData.typingWords,
                      style: TextStyles.h1(context),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(Strings.homeLead, style: TextStyles.leadOnDark),
            const SizedBox(height: 30),
            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: [
                AppButton(
                  title: Strings.startProject,
                  icon: Icons.arrow_forward_rounded,
                  onTap: () => AppNavigator.open(Routes.contactScreen),
                ),
                AppButton(
                  title: Strings.seeServices,
                  type: AppButtonType.outline,
                  isOnDark: true,
                  onTap: () => AppNavigator.open(Routes.servicesScreen),
                ),
              ],
            ),
            const SizedBox(height: 28),
            Wrap(
              spacing: 24,
              runSpacing: 10,
              children: [
                for (final String point in HeroData.points) _Point(text: point),
              ],
            ),
          ],
        ),
        right: const Center(heightFactor: 1, child: ProjectWindow()),
      ),
    );
  }
}

/// Small rounded label above the heading.
class _Label extends StatelessWidget {
  const _Label();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.chipOnDark,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.lineOnDark),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 9,
            height: 9,
            decoration: const BoxDecoration(
              color: Color(0xFF3DDC84),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              HeroData.label,
              style: TextStyles.small.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Point extends StatelessWidget {
  final String text;

  const _Point({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.check_circle_outline_rounded,
          size: 20,
          color: Color(0xFF6BEBA4),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyles.bodyOnDark.copyWith(fontSize: 15, height: 1.4),
        ),
      ],
    );
  }
}
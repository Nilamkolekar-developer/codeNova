import 'package:codenova/common_widgets/buttons.dart';
import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/two_columns.dart';
import 'package:codenova/models/who_we_are_model.dart';
import 'package:codenova/routes/app_navigator.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_assets.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

/// Picture on the left, company introduction on the right.
/// It can be used on any page.
class WhoWeAreSection extends StatelessWidget {
  const WhoWeAreSection({super.key});

  @override
  Widget build(BuildContext context) {
    return PageSection(
      child: TwoColumns(
        isStacked: !ResponsiveHelper.isDesktop(context),
        left: const _Picture(),
        right: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              WhoWeAreData.label,
              style: TextStyles.bold.copyWith(color: AppColors.magenta),
            ),
            const SizedBox(height: 12),
            GradientTitle(
              title: WhoWeAreData.title,
              glowTitle: WhoWeAreData.titleGlow,
              style: TextStyles.h2(context),
            ),
            const SizedBox(height: 18),
            const Text(WhoWeAreData.textOne, style: TextStyles.body),
            const SizedBox(height: 14),
            const Text(WhoWeAreData.textTwo, style: TextStyles.body),
            const SizedBox(height: 24),
            const _PointList(),
            const SizedBox(height: 30),
            AppButton(
              title: WhoWeAreData.button,
              icon: Icons.arrow_forward_rounded,
              onTap: () => AppNavigator.open(Routes.servicesScreen),
            ),
          ],
        ),
      ),
    );
  }
}

class _Picture extends StatelessWidget {
  const _Picture();

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(26);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Space below, so the white box can come out of the picture.
        Padding(
          padding: const EdgeInsets.only(bottom: 26),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              boxShadow: const [
                BoxShadow(
                  color: Color(0x334A2BC0),
                  blurRadius: 50,
                  offset: Offset(0, 22),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: radius,
              child: AspectRatio(
                aspectRatio: 3 / 2,
                child: Image.asset(
                  '${AppAssets.imagePath}${WhoWeAreData.image}',
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.medium,
                  semanticLabel: 'CodeNova team working together',
                ),
              ),
            ),
          ),
        ),
        const Positioned(left: 24, bottom: 0, child: _Badge()),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x331B105C),
            blurRadius: 28,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            WhoWeAreData.badgeNumber,
            style: TextStyles.h3.copyWith(
              fontSize: 34,
              height: 1.1,
              color: AppColors.magenta,
            ),
          ),
          const Text(WhoWeAreData.badgeText, style: TextStyles.small),
        ],
      ),
    );
  }
}

/// Points with a tick, two in each row. One in each row on a phone.
class _PointList extends StatelessWidget {
  const _PointList();

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveHelper.isMobile(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = isMobile
            ? constraints.maxWidth
            : (constraints.maxWidth - 16) / 2;

        return Wrap(
          spacing: 16,
          runSpacing: 14,
          children: [
            for (final String point in WhoWeAreData.points)
              SizedBox(
                width: width,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.check_circle_outline_rounded,
                      size: 22,
                      color: AppColors.magenta,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        point,
                        style: TextStyles.body.copyWith(
                          height: 1.4,
                          color: AppColors.ink,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
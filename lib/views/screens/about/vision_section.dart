import 'package:codenova/common_widgets/glass_card.dart';
import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/responsive_grid.dart';
import 'package:codenova/models/company_model.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/sizes.dart';
import 'package:flutter/material.dart';

/// Vision and mission as two big colour panels, values as four cards below.
class VisionSection extends StatelessWidget {
  const VisionSection({super.key});

  @override
  Widget build(BuildContext context) {
    final int columns = ResponsiveHelper.value(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 4,
    );

    return PageSection(
      style: SectionStyle.tint,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientTitle(
            title: CompanyData.title,
            glowTitle: CompanyData.titleGlow,
            style: TextStyles.h2(context),
          ),
          const SizedBox(height: 36),
          ResponsiveGrid(
            rowSizes: [ResponsiveHelper.isMobile(context) ? 1 : 2],
            children: const [
              _BigPanel(
                item: CompanyData.vision,
                colors: [AppColors.indigo, AppColors.violet],
              ),
              _BigPanel(
                item: CompanyData.mission,
                colors: [AppColors.violet, AppColors.magenta],
              ),
            ],
          ),
          const SizedBox(height: 56),
          GradientTitle(
            title: CompanyData.valuesTitle,
            glowTitle: CompanyData.valuesTitleGlow,
            style: TextStyles.h2(context),
          ),
          const SizedBox(height: 30),
          ResponsiveGrid(
            rowSizes: [columns],
            children: [
              for (final ValueModel value in CompanyData.values)
                _ValueCard(value: value),
            ],
          ),
        ],
      ),
    );
  }
}

class _BigPanel extends StatelessWidget {
  final ValueModel item;
  final List<Color> colors;

  const _BigPanel({required this.item, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Sizes.fluid(context, 26, 42)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 40,
            offset: Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(item.icon, size: 32, color: AppColors.violet),
          ),
          const SizedBox(height: 24),
          Text(
            item.title,
            style: TextStyles.h3.copyWith(
              fontSize: 28,
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            item.description,
            style: TextStyles.leadOnDark.copyWith(color: AppColors.white),
          ),
        ],
      ),
    );
  }
}

class _ValueCard extends StatelessWidget {
  final ValueModel value;

  const _ValueCard({required this.value});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: AppColors.beam,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(value.icon, size: 28, color: AppColors.white),
          ),
          const SizedBox(height: 20),
          Text(value.title, style: TextStyles.h3),
          const SizedBox(height: 8),
          Text(value.description, style: TextStyles.body),
        ],
      ),
    );
  }
}
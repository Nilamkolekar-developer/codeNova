import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/responsive_grid.dart';
import 'package:codenova/models/why_us_model.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

/// Reasons to choose CodeNova, on the starry banner background.
class WhyUsSection extends StatelessWidget {
  const WhyUsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final int columns = ResponsiveHelper.value(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 3,
    );

    return PageSection(
      style: SectionStyle.banner,
      child: Column(
        children: [
          Text(
            WhyUsData.label,
            style: TextStyles.bold.copyWith(color: AppColors.cyan),
          ),
          const SizedBox(height: 10),
          GradientTitle(
            title: WhyUsData.title,
            glowTitle: WhyUsData.titleGlow,
            style: TextStyles.h2(context).copyWith(color: AppColors.white),
            isCentered: true,
            isOnDark: true,
          ),
          const SizedBox(height: 44),
          ResponsiveGrid(
            rowSizes: [columns],
            gap: 22,
            children: [
              for (final ReasonModel reason in WhyUsData.reasons)
                _ReasonCard(reason: reason),
            ],
          ),
        ],
      ),
    );
  }
}

/// See-through card. With the mouse on it, the card lifts up and the
/// icon turns a little.
class _ReasonCard extends StatefulWidget {
  final ReasonModel reason;

  const _ReasonCard({required this.reason});

  @override
  State<_ReasonCard> createState() => _ReasonCardState();
}

class _ReasonCardState extends State<_ReasonCard> {
  static const Duration _duration = Duration(milliseconds: 220);

  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: _duration,
        transform: Matrix4.translationValues(0, _isHovered ? -6 : 0, 0),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: _isHovered ? 0.18 : 0.1),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: _isHovered
                ? AppColors.glowColors.last
                : AppColors.lineOnDark,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedRotation(
              duration: _duration,
              turns: _isHovered ? 0.02 : 0,
              child: Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  gradient: AppColors.beam,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  widget.reason.icon,
                  size: 29,
                  color: AppColors.white,
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              widget.reason.title,
              style: TextStyles.h3.copyWith(color: AppColors.white),
            ),
            const SizedBox(height: 8),
            Text(widget.reason.description, style: TextStyles.bodyOnDark),
          ],
        ),
      ),
    );
  }
}
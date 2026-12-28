import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/sizes.dart';
import 'package:flutter/material.dart';

/// Top part of a page: small label, heading and text in the centre,
/// with soft light in the corners.
class PageBanner extends StatelessWidget {
  final String label;
  final String title;
  final String glowTitle;
  final String lead;
  final double? bottom;

  const PageBanner({
    super.key,
    required this.label,
    required this.title,
    required this.glowTitle,
    required this.lead,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Stack(
        children: [
          const Positioned(
            left: -260,
            top: -260,
            child: _Glow(size: 720, color: Color(0x80D81B83)),
          ),
          const Positioned(
            right: -240,
            bottom: -380,
            child: _Glow(size: 760, color: Color(0x5935E7F6)),
          ),
          PageSection(
            style: SectionStyle.banner,
            top: Sizes.pageTop + 28,
            bottom: bottom,
            child: Center(
              heightFactor: 1,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Column(
                  children: [
                    _Label(text: label),
                    const SizedBox(height: 24),
                    GradientTitle(
                      title: title,
                      glowTitle: glowTitle,
                      style: TextStyles.h1(context),
                      isCentered: true,
                      isOnDark: true,
                    ),
                    const SizedBox(height: 18),
                    Text(
                      lead,
                      style: TextStyles.leadOnDark,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;

  const _Label({required this.text});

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
            decoration: BoxDecoration(
              color: AppColors.glowColors.last,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: TextStyles.small.copyWith(
              color: AppColors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  final double size;
  final Color color;

  const _Glow({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
          ),
        ),
      ),
    );
  }
}
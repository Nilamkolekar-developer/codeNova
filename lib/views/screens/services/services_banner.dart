import 'package:codenova/common_widgets/buttons.dart';
import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/routes/app_navigator.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/sizes.dart';
import 'package:codenova/utils/strings.dart';
import 'package:flutter/material.dart';

/// Top part of the Services page: label, heading, text and two buttons.
class ServicesBanner extends StatelessWidget {
  static const String _label = 'Our services';
  static const String _browse = 'Browse services';

  /// Scrolls down to the service cards.
  final VoidCallback onBrowse;

  const ServicesBanner({super.key, required this.onBrowse});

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
            bottom: -340,
            child: _Glow(size: 760, color: Color(0x5935E7F6)),
          ),
          PageSection(
            style: SectionStyle.banner,
            top: Sizes.pageTop + 28,
            child: Center(
              heightFactor: 1,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Column(
                  children: [
                    const _Label(text: _label),
                    const SizedBox(height: 24),
                    GradientTitle(
                      title: Strings.servicesTitle,
                      glowTitle: Strings.servicesTitleGlow,
                      style: TextStyles.h1(context),
                      isCentered: true,
                      isOnDark: true,
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      Strings.servicesLead,
                      style: TextStyles.leadOnDark,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 34),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 14,
                      runSpacing: 14,
                      children: [
                        AppButton(
                          title: Strings.getQuote,
                          icon: Icons.arrow_forward_rounded,
                          onTap: () =>
                              AppNavigator.open(Routes.contactScreen),
                        ),
                        AppButton(
                          title: _browse,
                          type: AppButtonType.outline,
                          isOnDark: true,
                          onTap: onBrowse,
                        ),
                      ],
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

/// Small rounded label with a dot.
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

/// Soft round light in the corner.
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
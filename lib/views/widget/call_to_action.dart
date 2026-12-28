import 'package:codenova/common_widgets/buttons.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/routes/app_navigator.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/sizes.dart';
import 'package:flutter/material.dart';

/// Bright panel at the end of a page that opens the Contact page.
class CallToAction extends StatelessWidget {
  final String title;
  final String description;
  final String buttonTitle;

  const CallToAction({
    super.key,
    required this.title,
    required this.description,
    required this.buttonTitle,
  });

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveHelper.isMobile(context);

    final Widget text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            title,
            style: TextStyles.h2(context).copyWith(color: AppColors.white),
          ),
        ),
        const SizedBox(height: 16),
        Text(description, style: TextStyles.leadOnDark),
      ],
    );

    final Widget button = AppButton(
      title: buttonTitle,
      type: AppButtonType.white,
      onTap: () => AppNavigator.open(Routes.contactScreen),
    );

    return PageSection(
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Sizes.fluid(context, 24, 66),
          vertical: Sizes.fluid(context, 36, 70),
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          gradient: AppColors.callToAction,
        ),
        child: isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [text, const SizedBox(height: 28), button],
              )
            : Row(
                children: [
                  Expanded(child: text),
                  const SizedBox(width: 32),
                  button,
                ],
              ),
      ),
    );
  }
}
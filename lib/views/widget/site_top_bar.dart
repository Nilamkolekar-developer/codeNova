import 'package:codenova/api/app_urls.dart';
import 'package:codenova/services/launcher_service.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_constants.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/sizes.dart';
import 'package:codenova/utils/strings.dart';
import 'package:flutter/material.dart';

/// Thin strip above the menu: tagline on the left, phone and email on the right.
class SiteTopBar extends StatelessWidget {
  const SiteTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = ResponsiveHelper.isDesktop(context);

    final Widget tagline = FittedBox(
      fit: BoxFit.scaleDown,
      alignment: isDesktop ? Alignment.centerLeft : Alignment.center,
      child: Text(
        ResponsiveHelper.isMobile(context)
            ? Strings.taglineShort
            : Strings.tagline,
        maxLines: 1,
        style: TextStyles.small.copyWith(
          color: AppColors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );

    return Container(
      height: Sizes.topBarHeight,
      width: double.infinity,
      color: AppColors.topBar,
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.getResponsivePadding(context),
      ),
      alignment: Alignment.center,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Sizes.maxContentWidth),
        child: isDesktop
            ? Row(
                children: [
                  Expanded(child: tagline),
                  const SizedBox(width: 24),
                  _ContactLink(
                    icon: Icons.phone_outlined,
                    title: AppConstants.phone,
                    onTap: () => LauncherService.open(AppURLs.phone),
                  ),
                  const SizedBox(width: 20),
                  _ContactLink(
                    icon: Icons.mail_outline_rounded,
                    title: AppConstants.email,
                    onTap: () => LauncherService.open(AppURLs.email),
                  ),
                ],
              )
            : tagline,
      ),
    );
  }
}

class _ContactLink extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ContactLink({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        hoverColor: AppColors.chipOnDark,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 17, color: AppColors.cyan),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyles.small.copyWith(color: AppColors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
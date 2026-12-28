import 'package:codenova/api/app_urls.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/models/contact_info_model.dart';
import 'package:codenova/models/service_item_model.dart';
import 'package:codenova/routes/app_navigator.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/services/launcher_service.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_assets.dart';
import 'package:codenova/utils/app_constants.dart';
import 'package:codenova/utils/constants/device_type.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/strings.dart';
import 'package:codenova/views/widget/site_nav_bar.dart';
import 'package:flutter/material.dart';

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

  static const int _maxServices = 6;

  @override
  Widget build(BuildContext context) {
    final Widget pages = _LinkColumn(
      title: Strings.pages,
      children: [
        for (final (String name, String route) in sitePages)
          _FooterLink(title: name, onTap: () => AppNavigator.open(route)),
      ],
    );
    final Widget services = _LinkColumn(
      title: ContactInfoData.footerServices,
      children: [
        for (final ServiceItemModel service in ServiceData.offered.take(
          _maxServices,
        ))
          _FooterLink(
            title: service.title,
            onTap: () => AppNavigator.open(Routes.servicesScreen),
          ),
      ],
    );
    final Widget contact = _LinkColumn(
      title: ContactInfoData.footerContact,
      children: [
        _FooterLink(
          icon: Icons.mail_outline_rounded,
          title: AppConstants.email,
          onTap: () => LauncherService.open(AppURLs.email),
        ),
        _FooterLink(
          icon: Icons.call_outlined,
          title: AppConstants.phone,
          onTap: () => LauncherService.open(AppURLs.phone),
        ),
        _FooterLink(
          icon: Icons.chat_outlined,
          title: Strings.chatWhatsApp,
          onTap: () => LauncherService.open(AppURLs.whatsApp()),
        ),
      ],
    );

    return DecoratedBox(
      decoration: const BoxDecoration(color: AppColors.footer),
      child: PageSection(
        style: SectionStyle.banner,
        top: 60,
        bottom: 30,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _columns(context, pages, services, contact),
            const SizedBox(height: 34),
            const Divider(color: AppColors.lineOnDark, height: 1),
            const SizedBox(height: 20),
            Text(
              '© ${DateTime.now().year} CodeNova. All rights reserved.',
              style: TextStyles.small.copyWith(color: AppColors.dim),
            ),
          ],
        ),
      ),
    );
  }

  /// Four columns on a computer, two on a tablet, one on a phone.
  Widget _columns(
    BuildContext context,
    Widget pages,
    Widget services,
    Widget contact,
  ) {
    const Widget brand = _Brand();

    switch (ResponsiveHelper.getDeviceType(context)) {
      case DeviceType.desktop:
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(flex: 7, child: brand),
            const SizedBox(width: 40),
            Expanded(flex: 3, child: pages),
            Expanded(flex: 6, child: services),
            Expanded(flex: 6, child: contact),
          ],
        );
      case DeviceType.tablet:
        return Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(child: brand),
                const SizedBox(width: 40),
                Expanded(child: contact),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: services),
                const SizedBox(width: 40),
                Expanded(child: pages),
              ],
            ),
          ],
        );
      case DeviceType.mobile:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            brand,
            const SizedBox(height: 32),
            pages,
            const SizedBox(height: 26),
            services,
            const SizedBox(height: 26),
            contact,
          ],
        );
    }
  }
}

/// Logo, short text and social media buttons.
class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              AppAssets.logoMark,
              width: 56,
              height: 56,
              filterQuality: FilterQuality.medium,
              excludeFromSemantics: true,
            ),
            const SizedBox(width: 14),
            Image.asset(
              AppAssets.logoWord,
              width: 170,
              filterQuality: FilterQuality.medium,
              semanticLabel: 'CodeNova',
            ),
          ],
        ),
        const SizedBox(height: 18),
        const Text(Strings.footerText, style: TextStyles.bodyOnDark),
        if (ContactInfoData.socials.isNotEmpty) ...[
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final SocialModel social in ContactInfoData.socials)
                OutlinedButton(
                  onPressed: () => LauncherService.open(Uri.parse(social.url)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.white,
                    side: const BorderSide(color: AppColors.lineOnDark),
                  ),
                  child: Text(social.title),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _LinkColumn extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _LinkColumn({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyles.h3.copyWith(fontSize: 19, color: AppColors.white),
        ),
        const SizedBox(height: 8),
        ...children,
      ],
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final IconData? icon;

  const _FooterLink({required this.title, required this.onTap, this.icon});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 10),
        foregroundColor: AppColors.white,
        alignment: Alignment.centerLeft,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 20, color: AppColors.cyan),
            const SizedBox(width: 12),
          ],
          Flexible(
            child: Text(
              title,
              style: TextStyles.bodyOnDark.copyWith(height: 1.35),
            ),
          ),
        ],
      ),
    );
  }
}
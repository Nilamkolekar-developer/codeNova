import 'package:codenova/common_widgets/buttons.dart';
import 'package:codenova/routes/app_navigator.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_assets.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/sizes.dart';
import 'package:codenova/utils/strings.dart';
import 'package:flutter/material.dart';

/// Page name and route, used by the menu bar and the footer.
const List<(String, String)> sitePages = [
  (Strings.home, Routes.homeScreen),
  (Strings.services, Routes.servicesScreen),
  (Strings.about, Routes.aboutScreen),
  (Strings.contact, Routes.contactScreen),
];

/// Menu bar: logo, page links and the "Get a Quote" button.
class SiteNavBar extends StatelessWidget {
  final String currentRoute;

  const SiteNavBar({super.key, required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveHelper.isMobile(context);
    final bool isDesktop = ResponsiveHelper.isDesktop(context);

    return Container(
      height: Sizes.navBarHeight,
      width: double.infinity,
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.getResponsivePadding(context),
      ),
      decoration: const BoxDecoration(
        color: AppColors.navBar,
        border: Border(bottom: BorderSide(color: AppColors.line)),
        boxShadow: [
          BoxShadow(
            color: Color(0x2E170D55),
            blurRadius: 24,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Sizes.maxContentWidth),
        child: Material(
          type: MaterialType.transparency,
          child: Row(
            children: [
              const _Logo(),
              const Spacer(),
              if (isDesktop)
                for (final (String name, String route) in sitePages)
                  _NavLink(
                    title: name,
                    isSelected: route == currentRoute,
                    onTap: () => AppNavigator.open(route),
                  ),
              if (!isMobile) ...[
                const SizedBox(width: 16),
                AppButton(
                  title: Strings.getQuote,
                  icon: Icons.arrow_forward_rounded,
                  isSmall: true,
                  onTap: () => AppNavigator.open(Routes.contactScreen),
                ),
                SizedBox(width: isDesktop ? 40 : 0),
              ],
              if (!isDesktop) ...[
                const SizedBox(width: 6),
                _MobileMenu(currentRoute: currentRoute),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'CodeNova home',
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => AppNavigator.open(Routes.homeScreen),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 50,
              height: 50,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: AppColors.indigo,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Image.asset(
                AppAssets.logoMark,
                filterQuality: FilterQuality.medium,
                excludeFromSemantics: true,
              ),
            ),
            const SizedBox(width: 12),
            Image.asset(
              AppAssets.logoWordDark,
              width: 160,
              filterQuality: FilterQuality.medium,
              excludeFromSemantics: true,
            ),
          ],
        ),
      ),
    );
  }
}

/// Page link with a glowing line below the open page.
class _NavLink extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavLink({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      selected: isSelected,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        hoverColor: AppColors.chip,
        focusColor: AppColors.violet.withValues(alpha: 0.18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: TextStyles.bold.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isSelected ? AppColors.magenta : AppColors.ink,
                ),
              ),
              const SizedBox(height: 6),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: isSelected ? 28 : 0,
                height: 3,
                decoration: BoxDecoration(
                  gradient: AppColors.beam,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileMenu extends StatelessWidget {
  final String currentRoute;

  const _MobileMenu({required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: 'Open menu',
      icon: const Icon(Icons.menu_rounded, color: AppColors.ink),
      color: AppColors.background,
      offset: const Offset(0, 58),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppColors.line),
      ),
      onSelected: AppNavigator.open,
      itemBuilder: (context) => [
        for (final (String name, String route) in sitePages)
          PopupMenuItem<String>(
            value: route,
            child: Text(
              name,
              style: TextStyles.bold.copyWith(
                color: route == currentRoute ? AppColors.magenta : AppColors.ink,
              ),
            ),
          ),
      ],
    );
  }
}
import 'package:codenova/api/app_urls.dart';
import 'package:codenova/common_widgets/glass_card.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/responsive_grid.dart';
import 'package:codenova/models/contact_info_model.dart';
import 'package:codenova/services/launcher_service.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_constants.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/strings.dart';
import 'package:flutter/material.dart';

/// Email, call and online meeting cards. They sit half on the banner and
/// half on the white page.
class ContactActions extends StatelessWidget {
  const ContactActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: Column(
            children: [
              Expanded(child: SizedBox()),
              Expanded(
                child: ColoredBox(
                  color: AppColors.background,
                  child: SizedBox(width: double.infinity),
                ),
              ),
            ],
          ),
        ),
        PageSection(
          style: SectionStyle.banner,
          top: 0,
          bottom: 0,
          child: ResponsiveGrid(
            rowSizes: [ResponsiveHelper.isDesktop(context) ? 3 : 1],
            children: [
              _ActionCard(
                icon: Icons.mail_rounded,
                title: Strings.emailUs,
                value: AppConstants.email,
                note: ContactInfoData.emailNote,
                onTap: () => LauncherService.open(AppURLs.email),
              ),
              _ActionCard(
                icon: Icons.call_rounded,
                title: Strings.callUs,
                value: AppConstants.phone,
                note: ContactInfoData.callNote,
                onTap: () => LauncherService.open(AppURLs.phone),
              ),
              _ActionCard(
                icon: Icons.videocam_rounded,
                title: ContactInfoData.meetTitle,
                value: ContactInfoData.meetValue,
                note: ContactInfoData.meetNote,
                onTap: () => LauncherService.open(
                  AppURLs.whatsApp(message: ContactInfoData.meetMessage),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String note;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.note,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          hoverColor: AppColors.tint,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    gradient: AppColors.beam,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, size: 26, color: AppColors.white),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: TextStyles.bold),
                      const SizedBox(height: 3),
                      Text(
                        value,
                        style: TextStyles.bold.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.magenta,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(note, style: TextStyles.small),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
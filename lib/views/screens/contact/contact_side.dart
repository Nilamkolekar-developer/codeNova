import 'package:codenova/api/app_urls.dart';
import 'package:codenova/models/contact_info_model.dart';
import 'package:codenova/services/launcher_service.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_constants.dart';
import 'package:codenova/utils/strings.dart';
import 'package:flutter/material.dart';

/// Cards next to the form: WhatsApp, office hours, jobs and internships.
class ContactSide extends StatelessWidget {
  const ContactSide({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _LinkCard(
          color: const Color(0xFF12833F),
          textColor: AppColors.white,
          icon: Icons.chat_rounded,
          title: Strings.chatWhatsApp,
          text: ContactInfoData.whatsAppNote,
          onTap: () => LauncherService.open(AppURLs.whatsApp()),
        ),
        const SizedBox(height: 20),
        const _HoursCard(),
        const SizedBox(height: 20),
        _LinkCard(
          color: AppColors.tint,
          textColor: AppColors.ink,
          icon: Icons.work_rounded,
          title: ContactInfoData.careerTitle,
          text: '${AppConstants.email}\n${ContactInfoData.careerNote}',
          onTap: () => LauncherService.open(
            AppURLs.enquiryEmail(
              subject: ContactInfoData.careerSubject,
              body: ContactInfoData.careerBody,
            ),
          ),
        ),
      ],
    );
  }
}

class _LinkCard extends StatelessWidget {
  final Color color;
  final Color textColor;
  final IconData icon;
  final String title;
  final String text;
  final VoidCallback onTap;

  const _LinkCard({
    required this.color,
    required this.textColor,
    required this.icon,
    required this.title,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(22);

    return Material(
      color: color,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        hoverColor: textColor.withValues(alpha: 0.08),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              Icon(icon, size: 36, color: textColor),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyles.h3.copyWith(
                        fontSize: 18,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      text,
                      style: TextStyles.small.copyWith(color: textColor),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward_rounded, size: 20, color: textColor),
            ],
          ),
        ),
      ),
    );
  }
}

class _HoursCard extends StatelessWidget {
  const _HoursCard();

  @override
  Widget build(BuildContext context) {
    const List<OfficeHourModel> hours = ContactInfoData.hours;

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
      decoration: BoxDecoration(
        color: AppColors.indigo,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.schedule_rounded, color: AppColors.cyan),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  ContactInfoData.hoursTitle,
                  style: TextStyles.h3.copyWith(
                    fontSize: 18,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (int i = 0; i < hours.length; i++)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 13),
              decoration: BoxDecoration(
                border: i == 0
                    ? null
                    : const Border(
                        top: BorderSide(color: AppColors.lineOnDark),
                      ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      hours[i].day,
                      style: TextStyles.small.copyWith(color: AppColors.dim),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    hours[i].time,
                    style: TextStyles.small.copyWith(
                      fontWeight: FontWeight.w600,
                      color: hours[i].isClosed
                          ? AppColors.glowColors.last
                          : AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
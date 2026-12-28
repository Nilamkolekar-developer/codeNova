import 'package:codenova/api/app_urls.dart';
import 'package:codenova/common_widgets/buttons.dart';
import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/two_columns.dart';
import 'package:codenova/logic/controller/services_controller.dart';
import 'package:codenova/models/faq_model.dart';
import 'package:codenova/services/launcher_service.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Heading and help box on the left, questions on the right.
/// On a phone, the help box comes after the questions.
class FaqSection extends GetView<ServicesController> {
  const FaqSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = ResponsiveHelper.isDesktop(context);

    return PageSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TwoColumns(
            isStacked: !isDesktop,
            leftFlex: 5,
            rightFlex: 8,
            alignment: CrossAxisAlignment.start,
            left: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  FaqData.label,
                  style: TextStyles.bold.copyWith(color: AppColors.magenta),
                ),
                const SizedBox(height: 10),
                GradientTitle(
                  title: FaqData.title,
                  glowTitle: FaqData.titleGlow,
                  style: TextStyles.h2(context),
                ),
                const SizedBox(height: 14),
                const Text(FaqData.lead, style: TextStyles.lead),
                if (isDesktop) ...[
                  const SizedBox(height: 32),
                  const _HelpBox(),
                ],
              ],
            ),
            right: Column(
              children: [
                for (int i = 0; i < FaqData.faqs.length; i++)
                  Obx(
                    () => _FaqTile(
                      faq: FaqData.faqs[i],
                      isOpen: controller.openFaq.value == i,
                      onTap: () => controller.toggleFaq(i),
                    ),
                  ),
              ],
            ),
          ),
          if (!isDesktop) ...[
            const SizedBox(height: 20),
            const _HelpBox(),
          ],
        ],
      ),
    );
  }
}

/// Colour box to ask a question on WhatsApp or by phone.
class _HelpBox extends StatelessWidget {
  const _HelpBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.indigo, AppColors.violet],
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 36,
            offset: Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.support_agent_rounded,
            size: 40,
            color: AppColors.cyan,
          ),
          const SizedBox(height: 14),
          Text(
            FaqData.helpTitle,
            style: TextStyles.h3.copyWith(color: AppColors.white),
          ),
          const SizedBox(height: 6),
          const Text(FaqData.helpText, style: TextStyles.bodyOnDark),
          const SizedBox(height: 22),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              AppButton(
                title: FaqData.whatsApp,
                icon: Icons.chat_rounded,
                type: AppButtonType.white,
                isSmall: true,
                onTap: () => LauncherService.open(
                  AppURLs.whatsApp(message: FaqData.whatsAppMessage),
                ),
              ),
              AppButton(
                title: FaqData.call,
                icon: Icons.call_rounded,
                type: AppButtonType.outline,
                isOnDark: true,
                isSmall: true,
                onTap: () => LauncherService.open(AppURLs.phone),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// One question. The full row can be tapped to open or close it.
class _FaqTile extends StatelessWidget {
  final FaqModel faq;
  final bool isOpen;
  final VoidCallback onTap;

  const _FaqTile({
    required this.faq,
    required this.isOpen,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(18);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: isOpen ? AppColors.tint : AppColors.background,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: isOpen ? AppColors.violet : AppColors.line),
        ),
        child: Semantics(
          button: true,
          expanded: isOpen,
          child: InkWell(
            borderRadius: radius,
            hoverColor: AppColors.chip,
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          gradient: isOpen ? AppColors.beam : null,
                          color: isOpen ? null : AppColors.chip,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Icon(
                          faq.icon,
                          size: 22,
                          color: isOpen ? AppColors.white : AppColors.violet,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          faq.question,
                          style: TextStyles.bold.copyWith(fontSize: 17),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Icon(
                        isOpen ? Icons.remove_rounded : Icons.add_rounded,
                        color: AppColors.magenta,
                      ),
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    alignment: Alignment.topCenter,
                    curve: Curves.easeOut,
                    child: isOpen
                        ? Padding(
                            // Starts below the question text, not the icon.
                            padding: const EdgeInsets.fromLTRB(58, 8, 24, 6),
                            child: Text(
                              faq.answer,
                              style: TextStyles.body.copyWith(
                                color: AppColors.ink,
                              ),
                            ),
                          )
                        : const SizedBox(width: double.infinity),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
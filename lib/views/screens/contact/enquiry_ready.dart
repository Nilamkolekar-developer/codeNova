import 'package:codenova/common_widgets/buttons.dart';
import 'package:codenova/logic/controller/contact_controller.dart';
import 'package:codenova/models/enquiry_text.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_enums.dart';
import 'package:codenova/utils/strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Shown after the visitor sends the form:
/// message sent, WhatsApp or email opened, or not sent.
class EnquiryReady extends GetView<ContactController> {
  const EnquiryReady({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isSent.value) {
        return _Result(
          icon: Icons.check_rounded,
          title: EnquiryText.sentTitle,
          text: EnquiryText.sentText,
          children: [
            AppButton(
              title: EnquiryText.another,
              type: AppButtonType.outline,
              onTap: controller.newEnquiry,
            ),
          ],
        );
      }

      final bool isOpened = controller.isOpened.value;
      final bool isWhatsApp =
          controller.openedWith.value == SendMethod.whatsApp;

      return _Result(
        icon: isOpened ? Icons.send_rounded : Icons.error_outline_rounded,
        title: isOpened ? Strings.readyTitle : EnquiryText.failedTitle,
        text: !isOpened
            ? EnquiryText.failedText
            : isWhatsApp
            ? Strings.readyWhatsApp
            : EnquiryText.emailOpened,
        message: controller.enquiry,
        children: [
          AppButton(
            title: controller.isCopied.value ? Strings.copied : Strings.copy,
            icon: controller.isCopied.value
                ? Icons.check_rounded
                : Icons.content_copy_rounded,
            onTap: controller.copyEnquiry,
          ),
          AppButton(
            title: Strings.backToForm,
            type: AppButtonType.outline,
            onTap: controller.backToForm,
          ),
        ],
      );
    });
  }
}

class _Result extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  /// Message of the visitor. Empty hides the box.
  final String message;
  final List<Widget> children;

  const _Result({
    required this.icon,
    required this.title,
    required this.text,
    required this.children,
    this.message = '',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: const BoxDecoration(
            gradient: AppColors.beam,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppColors.white, size: 30),
        ),
        const SizedBox(height: 22),
        Text(title, style: TextStyles.h3.copyWith(fontSize: 28)),
        const SizedBox(height: 10),
        Text(text, style: TextStyles.body),
        if (message.isNotEmpty) ...[
          const SizedBox(height: 22),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.field,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.line),
            ),
            child: SelectableText(
              message,
              style: TextStyles.body.copyWith(color: AppColors.ink),
            ),
          ),
        ],
        const SizedBox(height: 24),
        Wrap(spacing: 12, runSpacing: 12, children: children),
      ],
    );
  }
}
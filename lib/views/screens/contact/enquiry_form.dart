import 'package:codenova/common_widgets/buttons.dart';
import 'package:codenova/common_widgets/choice_pill.dart';
import 'package:codenova/common_widgets/text_field.dart';
import 'package:codenova/logic/controller/contact_controller.dart';
import 'package:codenova/models/enquiry_text.dart';
import 'package:codenova/models/need_model.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_enums.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/strings.dart';
import 'package:codenova/views/screens/services/enquiry_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EnquiryForm extends GetView<ContactController> {
  const EnquiryForm({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveHelper.isMobile(context);

    final Widget name = AppTextField(
      label: Strings.yourName,
      hint: Strings.yourNameHint,
      icon: Icons.person_outline_rounded,
      controller: controller.nameController,
      validator: controller.validateRequired,
      autofillHints: const [AutofillHints.name],
      textInputAction: TextInputAction.next,
    );
    final Widget contact = AppTextField(
      label: Strings.yourContact,
      hint: Strings.yourContactHint,
      icon: Icons.alternate_email_rounded,
      controller: controller.contactController,
      validator: controller.validateContact,
      textInputAction: TextInputAction.next,
    );
    final Widget whatsAppButton = AppButton(
      title: Strings.sendWhatsApp,
      icon: Icons.chat_rounded,
      type: AppButtonType.outline,
      onTap: () => controller.send(SendMethod.whatsApp),
    );
    final Widget sendButton = Obx(
      () => AppButton(
        title: controller.isSending.value
            ? EnquiryText.sending
            : EnquiryService.isReady
            ? EnquiryText.send
            : Strings.sendEmail,
        icon: Icons.send_rounded,
        onTap: () => controller.send(SendMethod.email),
      ),
    );

    return Form(
      key: controller.formKey,
      // Error text goes away as soon as the visitor corrects the field.
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            Strings.formTitle,
            style: TextStyles.h3.copyWith(fontSize: 26),
          ),
          const SizedBox(height: 6),
          const Text(Strings.formText, style: TextStyles.body),
          const SizedBox(height: 24),
          FieldLabel(
            label: Strings.need,
            child: Obx(() {
              final Set<String> selected = controller.selectedNeeds.toSet();
              return Wrap(
                spacing: 9,
                runSpacing: 9,
                children: [
                  for (final NeedModel need in NeedModel.all)
                    ChoicePill(
                      title: need.title,
                      icon: need.icon,
                      isSelected: selected.contains(need.title),
                      onTap: () => controller.toggleNeed(need.title),
                    ),
                ],
              );
            }),
          ),
          const SizedBox(height: 22),
          _pair(isMobile, name, contact),
          const SizedBox(height: 22),
          AppTextField(
            label: Strings.message,
            hint: Strings.messageHint,
            controller: controller.messageController,
            validator: controller.validateRequired,
            keyboardType: TextInputType.multiline,
            maxLines: 4,
          ),
          const SizedBox(height: 26),
          _pair(isMobile, sendButton, whatsAppButton, gap: 14),
        ],
      ),
    );
  }

  Widget _pair(bool isMobile, Widget first, Widget second, {double gap = 20}) {
    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [first, SizedBox(height: gap), second],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: first),
        SizedBox(width: gap),
        Expanded(child: second),
      ],
    );
  }
}
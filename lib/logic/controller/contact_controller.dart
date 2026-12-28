import 'package:codenova/api/app_urls.dart';
import 'package:codenova/services/launcher_service.dart';
import 'package:codenova/utils/app_enums.dart';
import 'package:codenova/utils/strings.dart';
import 'package:codenova/views/screens/services/enquiry_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ContactController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController contactController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  final RxSet<String> selectedNeeds = <String>{}.obs;

  /// Null while the visitor is filling the form.
  final Rxn<SendMethod> openedWith = Rxn<SendMethod>();
  final RxBool isOpened = false.obs;

  /// True while the message is going to the inbox.
  final RxBool isSending = false.obs;
  final RxBool isSent = false.obs;
  final RxBool isCopied = false.obs;

  void toggleNeed(String title) {
    if (!selectedNeeds.remove(title)) {
      selectedNeeds.add(title);
    }
  }

  String? validateRequired(String? value) {
    return (value ?? '').trim().isEmpty ? Strings.errorRequired : null;
  }

  /// Accepts a phone number or an email address.
  String? validateContact(String? value) {
    final String text = (value ?? '').trim();
    if (text.isEmpty) return Strings.errorRequired;
    final bool isEmail = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(text);
    final bool isPhone = RegExp(r'^\+?[\d\s\-()]{8,20}$').hasMatch(text);
    return isEmail || isPhone ? null : Strings.errorContact;
  }

  String get enquiry {
    return [
      'Name: ${nameController.text.trim()}',
      'Contact: ${contactController.text.trim()}',
      if (selectedNeeds.isNotEmpty) 'Need: ${selectedNeeds.join(', ')}',
      '',
      messageController.text.trim(),
    ].join('\n');
  }

  Future<void> send(SendMethod method) async {
    if (isSending.value) return;
    if (!(formKey.currentState?.validate() ?? false)) return;

    isCopied.value = false;
    isSent.value = false;

    if (method == SendMethod.email && EnquiryService.isReady) {
      await _sendDirectly();
    } else {
      await _openApp(method);
    }
    openedWith.value = method;
  }

  /// Sends the message to the company inbox. The visitor stays on the page.
  Future<void> _sendDirectly() async {
    isSending.value = true;
    isSent.value = await EnquiryService.send(
      name: nameController.text.trim(),
      contact: contactController.text.trim(),
      message: enquiry,
    );
    isOpened.value = false;
    isSending.value = false;
  }

  /// Opens WhatsApp or email with the message already written.
  Future<void> _openApp(SendMethod method) async {
    isOpened.value = await LauncherService.open(
      method == SendMethod.whatsApp
          ? AppURLs.whatsApp(message: enquiry)
          : AppURLs.enquiryEmail(
              subject: 'Enquiry from ${nameController.text.trim()}',
              body: enquiry,
            ),
    );
  }

  Future<void> copyEnquiry() async {
    await Clipboard.setData(ClipboardData(text: enquiry));
    isCopied.value = true;
  }

  /// Shows the form again. The text the visitor typed is still there.
  void backToForm() => openedWith.value = null;

  /// Empty form for one more message.
  void newEnquiry() {
    messageController.clear();
    selectedNeeds.clear();
    openedWith.value = null;
  }

  @override
  void onClose() {
    nameController.dispose();
    contactController.dispose();
    messageController.dispose();
    super.onClose();
  }
}
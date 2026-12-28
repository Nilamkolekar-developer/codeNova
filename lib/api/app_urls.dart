import 'package:codenova/utils/app_constants.dart';
import 'package:flutter/foundation.dart';

/// All links and server URLs of the website stay in this class.
class AppURLs {
  /// Service that sends the Contact form to your inbox.
  static Uri get enquiryForm => Uri.parse('https://api.web3forms.com/submit');

  static Uri get phone =>
      Uri.parse('tel:${AppConstants.phone.replaceAll(' ', '')}');

  static Uri get email => enquiryEmail(subject: '', body: '');

  /// Opens a WhatsApp chat with the company phone number.
  /// The phone number must have the country code, for example +91.
  static Uri whatsApp({String message = 'Hello CodeNova'}) {
    final String number = AppConstants.phone.replaceAll(RegExp(r'\D'), '');
    return Uri.parse(
      'https://wa.me/$number?text=${Uri.encodeComponent(message)}',
    );
  }

  /// On a phone it opens the email app. On a computer it opens Gmail in the
  /// browser, because many computers have no email app set up.
  static Uri enquiryEmail({required String subject, required String body}) {
    final String subjectText = Uri.encodeComponent(subject);
    final String bodyText = Uri.encodeComponent(body);
    final bool isPhone =
        defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;

    if (isPhone) {
      return Uri.parse(
        'mailto:${AppConstants.email}?subject=$subjectText&body=$bodyText',
      );
    }
    return Uri.parse(
      'https://mail.google.com/mail/?view=cm&fs=1'
      '&to=${Uri.encodeComponent(AppConstants.email)}'
      '&su=$subjectText&body=$bodyText',
    );
  }
}
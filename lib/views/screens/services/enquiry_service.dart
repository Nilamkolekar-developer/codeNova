import 'dart:convert';

import 'package:codenova/api/app_urls.dart';
import 'package:codenova/utils/app_logs.dart';
import 'package:http/http.dart' as http;

/// Sends the Contact form directly to your email inbox with Web3Forms.
class EnquiryService {
  /// Get this key from web3forms.com with your email address and paste it
  /// here. It is made to be public, so it is safe in the website.
  /// While it is empty, the form opens the visitor's email instead.
  static const String accessKey = '';

  static bool get isReady => accessKey.isNotEmpty;

  /// Returns true only when the service confirms that it took the message.
  static Future<bool> send({
    required String name,
    required String contact,
    required String message,
  }) async {
    try {
      final http.Response response = await http
          .post(
            AppURLs.enquiryForm,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode({
              'access_key': accessKey,
              'subject': 'Website enquiry from $name',
              'from_name': 'CodeNova website',
              'name': name,
              'contact': contact,
              // With this, "Reply" in your inbox goes to the visitor.
              if (contact.contains('@')) 'email': contact,
              'message': message,
            }),
          )
          .timeout(const Duration(seconds: 20));

      final Object? result = jsonDecode(response.body);
      final bool isSent =
          response.statusCode == 200 &&
          result is Map<String, dynamic> &&
          result['success'] == true;
      if (!isSent) errorLogs('Enquiry not sent: ${response.statusCode}');
      return isSent;
    } catch (error) {
      errorLogs('Enquiry not sent: $error');
      return false;
    }
  }
}
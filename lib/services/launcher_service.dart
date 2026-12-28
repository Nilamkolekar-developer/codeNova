import 'package:codenova/utils/app_logs.dart';
import 'package:url_launcher/url_launcher.dart';

class LauncherService {
  static Future<bool> open(Uri url) async {
    try {
      return await launchUrl(url);
    } catch (error) {
      errorLogs('Could not open link: $error');
      return false;
    }
  }
}

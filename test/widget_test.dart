import 'package:codenova/api/app_urls.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('enquiry email keeps spaces and new lines', () {
    final Uri url = AppURLs.enquiryEmail(
      subject: 'App enquiry',
      body: 'Name: A\nNeed: A new app',
    );
    expect(url.scheme, 'mailto');
    expect(url.queryParameters['subject'], 'App enquiry');
    expect(url.queryParameters['body'], 'Name: A\nNeed: A new app');
  });

  test('button gradient goes from violet to magenta', () {
    expect(AppColors.beamColors.first, AppColors.violet);
    expect(AppColors.beamColors.last, AppColors.magenta);
  });
}
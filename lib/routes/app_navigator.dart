import 'package:codenova/routes/routes_string.dart';
import 'package:get/get.dart';

/// Opens website pages. Only Home stays below the open page, so every page
/// is in the stack one time and the browser back button returns to Home.
class AppNavigator {
  static void open(String route) {
    if (Get.currentRoute == route) return;

    if (route != Routes.homeScreen) {
      Get.offNamedUntil(
        route,
        (page) => page.settings.name == Routes.homeScreen,
      );
      return;
    }

    bool isHomeFound = false;
    Get.until((page) {
      isHomeFound = page.settings.name == Routes.homeScreen;
      return isHomeFound || page.isFirst;
    });
    if (!isHomeFound) Get.offAllNamed(Routes.homeScreen);
  }
}

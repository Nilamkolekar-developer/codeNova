import 'package:codenova/models/platform_model.dart';
import 'package:codenova/models/static_data.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final Rx<PlatformModel> selectedPlatform = StaticData.platforms.first.obs;

  void selectPlatform(PlatformModel platform) {
    selectedPlatform.value = platform;
  }
}

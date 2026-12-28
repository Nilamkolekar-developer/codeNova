import 'package:codenova/logic/controller/pointer_controller.dart';
import 'package:get/get.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PointerController(), permanent: true);
  }
}

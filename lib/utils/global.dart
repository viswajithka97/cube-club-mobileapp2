import 'package:get/get.dart';

import '../controllers/user_controller.dart';
import '../root_page/controller/root_page_controller.dart';

class GlobalBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(UserController(), permanent: true);
    Get.put(RootPageController(), permanent: true);
  }
}

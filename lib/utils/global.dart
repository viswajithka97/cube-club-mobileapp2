import 'package:get/get.dart';

import '../controllers/user_controller.dart';

class GlobalBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(UserController(), permanent: true);
  }
}

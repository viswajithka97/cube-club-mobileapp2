import 'package:get/get.dart';

import '../connect_sdk/controller/connect_sdk_controller.dart';
import '../controllers/user_controller.dart';
import '../cube_bot/controller/chat_bot_controller.dart';
import '../home_page/controller/home_controller.dart';
import '../root_page/controller/root_page_controller.dart';
import '../store_page/controller/coupon_controller.dart';

class GlobalBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(UserController(), permanent: true);
    Get.put(RootPageController(), permanent: true);
    Get.put(CouponController(), permanent: true);
    Get.put(ChatBotController(), permanent: true);
    Get.put(HomeController(), permanent: true);
    Get.put(ConnectSDKController(), permanent: true);
  }
}

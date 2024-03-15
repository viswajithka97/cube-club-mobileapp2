import 'dart:convert';
import 'dart:developer';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:get/get.dart';

import '../../core/api_end_points/home_end_points.dart';
import '../../home_page/models/feed_model.dart';
import '../../utils/api_services.dart';

class UserActivityController extends GetxController {
  final userController = Get.find<UserController>();
  List<FeedDataModel> myFeedData = [];

  @override
  void onInit() {
    super.onInit();
    getMyActivities();
  }

  Future getMyActivities() async {
    try {
      final payload = {
        "api_name": "getChatFeed",
        "user_id": userController.user.value.userId.toString(),
        "is_selfactivities": 1,
      };
      log(payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: HomePageApiEndPoints.getFeedData,
        params: payload,
      );

      if (response != null) {
        final jsonMap = json.decode(response);
        myFeedData = List<FeedDataModel>.from(
          jsonMap["data"].map(
            (x) => FeedDataModel.fromJson(x),
          ),
        );
        update();
        return true;
      }
    } catch (e, stackTrace) {
      log("error in get my activity feed $e \n", stackTrace: stackTrace);
    }
  }
}

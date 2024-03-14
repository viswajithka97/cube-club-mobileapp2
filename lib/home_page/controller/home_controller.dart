import 'dart:convert';
import 'dart:developer';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/api_end_points/home_end_points.dart';
import 'package:get/get.dart';

import '../../utils/api_services.dart';
import '../models/feed_model.dart';

class HomeController extends GetxController {
  final userController = Get.find<UserController>();

  List<FeedDataModel> expertFeedData = [];
  List<FeedDataModel> clubFeedData = [];

  Future getExpertFeed() async {
    try {
      log("squad user id" + userController.user.value.userId.toString());
      final payload = {
        "api_name": "getChatFeed",
        "user_id": userController.user.value.userId.toString(),
        "is_expert": 1,
      };
      log(payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: HomePageApiEndPoints.getExpertFeed,
        params: payload,
      );

      if (response != null) {
        final jsonMap = json.decode(response);
        expertFeedData = List<FeedDataModel>.from(
          jsonMap["data"].map(
            (x) => FeedDataModel.fromJson(x),
          ),
        );

        update(["expert"]);
        return true;
      }
    } catch (e, stackTrace) {
      log("error in get expert feed $e \n", stackTrace: stackTrace);
    }
  }
}

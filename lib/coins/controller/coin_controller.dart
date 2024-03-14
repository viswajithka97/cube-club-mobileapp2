import 'dart:convert';
import 'dart:developer';

import 'package:Dopamine.fit/coins/model/coin_track_model.dart';
import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/api_end_points/coins_end_point.dart';
import 'package:get/get.dart';

import '../../utils/api_services.dart';

class CoinController extends GetxController {
  List<CoinTrackModel> coinTrackList = [];
  final userController = Get.find<UserController>();

  bool is_loading = true;
  getCoinsTrack() async {
    var payload = {
      "api_name": "getUserCoinTrack",
      "user_id": userController.user.value.userId,
    };
    log("getUserCoinTrack+payload" + payload.toString());
    update();
    try {
      final response = await ApiServices().apiPostMethod(
        apiUrl: CoinsEndPoints.getUserCoinTrack,
        params: payload,
      );
      if (response != null) {
        log("getUserCoinTrack_res" + response.toString());
        final jsonMap = json.decode(response);
        coinTrackList = List<CoinTrackModel>.from(
          jsonMap["data"].map(
            (x) => CoinTrackModel.fromJson(x),
          ),
        );
        is_loading = false;
        update();
      }
    } catch (e, stackTrace) {
      log("error in get getUserCoinTrack $e \n", stackTrace: stackTrace);
    }
  }
}

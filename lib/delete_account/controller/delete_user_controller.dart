import 'dart:convert';

import 'package:Dopamine.fit/core/api_end_points/user_end_points.dart';
import 'package:get/get.dart';

import '../../utils/api_services.dart';

class DeleteUserController extends GetxController {
  Future restoreUserAccount({required int userId}) async {
    final payload = {
      "api_name": "restoreUserAccount",
      "user_id": userId,
    };

    print(payload.toString());
    final response = await ApiServices().apiPostMethod(
        apiUrl: UserEndPoints.deleteAccountApi,
        params: payload,
        isHeadersDisabled: true);
    print(response.toString());

    if (response != null) {
      print("restoreUserAccount" + response.toString());
      final jsonMap = json.decode(response);

      update();
      // log("dataaa" + dietAndCuisineModel.value.cuisine![0].name);
      return jsonMap;
    }
  }
}

import 'dart:convert';
import 'dart:developer';

import 'package:Dopamine.fit/core/api_end_points/activity_end_points.dart';
import 'package:get/get.dart';

import '../../utils/api_services.dart';
import '../models/activity_list_model.dart';
import '../models/category_list_model.dart';
import '../models/selected_activity_model.dart';
import '../models/sub_category_model.dart';

class ActivityController extends GetxController {
  var isVideoSelected = false.obs;
  var isVideoRecording = false.obs;
  List<CategoryListModel> categoryList = [];
  List<CategoryListModel> searchCategoryList = [];
  List<ActivityListModel> activityListModel = [];
  List<ActivityListModel> searchActivityListModel = [];
  List<SubCatData> subCatModel = [];
  List<int> filteredSubCatIdList = [];

  List<SelectedActivityModel> selectedActivityModelList = [];

  List<ProofClicked> proofsClicked = [];

// for tracking sets/reps/time
  var repsCount = 10.obs;
  var setsCount = 3.obs;
  var activityHourTime = "00".obs;
  var trackingType = "".obs;
  var activityMinuteTime = 10.obs;
  int count = 0;

  // selected category id and name
  var selectedCategoryId = 0.obs;
  var selectedCategoryName = "".obs;

  Future getCategory() async {
    try {
      final payload = {
        "api_name": "getActivityList",
        "challenge_cat": 1,
      };

      log("getActivityList" + payload.toString());

      final response = await ApiServices().apiPostMethod(
        apiUrl: ActivityApiEndPoints.getActivitesList,
        params: payload,
      );

      if (response != null) {
        log("getActivityList" + response.toString());
        final jsonMap = json.decode(response);
        categoryList = List<CategoryListModel>.from(
          jsonMap["data"].map(
            (x) => CategoryListModel.fromJson(x),
          ),
        );
        searchCategoryList = categoryList;
        update(["category"]);
        return true;
      }
    } catch (e, stackTrace) {
      log("error in getActivityList => $e\n", stackTrace: stackTrace);
    }
  }

// getting activity list after selection of category
  Future getActivityList({int category_id = 0}) async {
    final payload = {
      "api_name": "getActivityList",
      "category_id": category_id,
    };

    log("getActivityList_pay" + payload.toString());

    final response = await ApiServices().apiPostMethod(
      apiUrl: ActivityApiEndPoints.getActivitesList,
      params: payload,
    );

    if (response != null) {
      print("getActivityList" + response.toString());
      final jsonMap = json.decode(response);
      activityListModel = List<ActivityListModel>.from(
        jsonMap["data"].map(
          (x) => ActivityListModel.fromJson(x),
        ),
      );
      searchActivityListModel = activityListModel;
      update(["activities"]);
      return true;
    }
  }

// getting sub category list after selection of category
  Future getSubCategoryData({int category_id = 0}) async {
    final payload = {
      "api_name": "getActivityList",
      "category_id": category_id,
      "chip_data": 1,
    };

    print("getSubCategoryData" + payload.toString());

    final response = await ApiServices().apiPostMethod(
      apiUrl: ActivityApiEndPoints.getActivitesList,
      params: payload,
    );

    if (response != null) {
      print("getActivityList" + response.toString());
      final jsonMap = json.decode(response);
      subCatModel = List<SubCatData>.from(
        jsonMap["data"].map(
          (x) => SubCatData.fromJson(x),
        ),
      );

      update(["activity"]);
      return true;
    }
  }

  Future filterActivityList({int category_id = 0}) async {
    final payload = {
      "api_name": "getActivityList",
      "category_id": category_id,
      "subcategory_id": filteredSubCatIdList
    };

    print("filterActivityList" + payload.toString());

    final response = await ApiServices().apiPostMethod(
      apiUrl: ActivityApiEndPoints.getActivitesList,
      params: payload,
    );

    if (response != null) {
      print("getActivityList" + response.toString());
      final jsonMap = json.decode(response);
      activityListModel = List<ActivityListModel>.from(
        jsonMap["data"].map(
          (x) => ActivityListModel.fromJson(x),
        ),
      );
      searchActivityListModel = activityListModel;
      update(["activity"]);
      return true;
    }
  }

  increaseActivityTime() {
    if (activityMinuteTime.value != 50 && count < 2) {
      activityMinuteTime.value = activityMinuteTime.value + 10;
    } else if (count < 2) {
      count = count + 1;
      activityHourTime.value = "0${count}";
      activityMinuteTime.value = 00;
    } else {
      activityMinuteTime.value = 00;
    }
  }

  decreaseActivityTime() {
    if (activityMinuteTime.value != 0 && count >= 0) {
      if (count == 0 && activityMinuteTime.value == 10) {
        // not going less that 00:10
      } else {
        activityMinuteTime.value = activityMinuteTime.value - 10;
      }
    } else if (count != 0) {
      count = count - 1;
      activityHourTime.value = "0${count}";
      activityMinuteTime.value = 50;
    }
  }

  bool checkIsActivityAdded(int id) {
    for (var element in selectedActivityModelList) {
      if (element.activityId == id) {
        return true;
      }
    }
    return false;
    // update();
  }

  String returnTime(String timeString) {
    if (timeString.length > 1) {
      List<String> parts = timeString.split(':');
      int hours = int.parse(parts[0]);
      int minutes = int.parse(parts[1]);

      if (hours == 0) {
        return minutes.toString();
      } else {
        return timeString;
      }
    } else {
      log("Hiii");
      return timeString;
    }
  }
}

class ProofClicked {
  final String path;
  final String type;

  ProofClicked({
    required this.path,
    required this.type,
  });
}

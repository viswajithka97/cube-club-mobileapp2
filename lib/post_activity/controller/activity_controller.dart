import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/api_end_points/activity_end_points.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:mime/mime.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_compress/video_compress.dart';

// import 'package:video_compress/video_compress.dart';

import '../../root_page/pages/root_page.dart';
import '../../utils/api_services.dart';
import '../../utils/common_widgets.dart';
import '../models/activity_list_model.dart';
import '../models/category_list_model.dart';
import '../models/product_details_model.dart';
import '../models/selected_activity_model.dart';
import '../models/sub_category_model.dart';

class ActivityController extends GetxController {
  var activityHourTime = "00".obs;
  List<ActivityListModel> activityListModel = [];
  var activityMinuteTime = 10.obs;
  var activityTotalHour = "00".obs;
  var activityTotalMinute = 10.obs;
  List<CategoryListModel> categoryList = [];
  int count = 0;
  List<int> filteredSubCatIdList = [];
  var productDetails = ProductDetailsModel().obs;

  // individual activity

  List<int> individualActivityIds = [];

  var isSharePostClicked = false.obs;
  var isVideoRecording = false.obs;
// for camera / video
  var isVideoSelected = false.obs;

// post id

  var post_id = 0.obs;

  var proofIndex = 0.obs;

  // qr code
  // var product_id = "TCC-AD-20".obs;
  var product_id = "".obs;
  var is_product_loading = true.obs;
// for uploading files
  List<ProofClicked> proofsClicked = [];

// for tracking sets/reps/time
  var repsCount = 10.obs;

  List<ActivityListModel> searchActivityListModel = [];
  List<CategoryListModel> searchCategoryList = [];
  List<SelectedActivityModel> selectedActivityModelList = [];
  // selected category id and name
  var selectedCategoryId = 0.obs;

  var selectedCategoryName = "".obs;
  var setsCount = 3.obs;
  var subCatId = 0.obs;
  List<SubCatData> subCatModel = [];
  var trackingType = "".obs;
  var uploadedProofs = <UploadedProofModel>[].obs;
  final userController = Get.find<UserController>();
// for ai workout

  var workOutlevel = "Beginner".obs;

  Future getPostId(
      {required String categoryName, required int categoryId}) async {
    try {
      final payload = product_id.value.isNotEmpty
          ? {
              "api_name": "sharePost",
              "user_id": userController.user.value.userId,
              "SKU_code": product_id.value,
              "category": categoryName,
            }
          : {
              "api_name": "sharePost",
              "user_id": userController.user.value.userId,
              "category": categoryName,
            };

      log("sharePost" + payload.toString());

      final response = await ApiServices().apiPostMethod(
        apiUrl: ActivityApiEndPoints.getPostId,
        params: payload,
      );

      if (response != null) {
        final jsonMap = json.decode(response);
        log("sharePost response \n" + response);

        post_id.value = jsonMap["data"]["result"][0]["post_id"];
        getActivityList(category_id: categoryId);
        getSubCategoryData(category_id: categoryId);
        return true;
      }
    } catch (e, stackTrace) {
      log("error in get post id $e", stackTrace: stackTrace);
    }
  }

  Future sharePost({
    required String feedback,
    required BuildContext context,
    bool isFromDispose = false,
  }) async {
    isSharePostClicked.value = true;
    final payload = product_id.value.isNotEmpty
        ? {
            "api_name": "sharePost",
            "user_id": userController.user.value.userId,
            "post_id": post_id.value,
            "feedback": feedback,
            "is_delete": isFromDispose == true ? 1 : 0,
            "SKU_code": product_id.value,
            "duration":
                "${activityTotalHour.value}:${activityTotalMinute.value == 0 ? "00" : activityTotalMinute.value}",
          }
        : {
            "api_name": "sharePost",
            "user_id": userController.user.value.userId,
            "post_id": post_id.value,
            "feedback": feedback,
            "is_delete": isFromDispose == true ? 1 : 0,
            "duration":
                "${activityTotalHour.value}:${activityTotalMinute.value == 0 ? "00" : activityTotalMinute.value}",
          };

    print("share post payload " + payload.toString());

    try {
      var response = await ApiServices().apiPostMethod(
        apiUrl: ActivityApiEndPoints.sharePost,
        params: payload,
      );

      if (response != null) {
        log("share post response \n $response");
        final jsonMap = json.decode(response);
        userController.earnedCoins.value =
            jsonMap["data"]["result"][0]["earned_coins"];
        userController.userTotalCoins.value =
            jsonMap["data"]["userCoins"][0]["user_coins"];

        if (product_id.value.isNotEmpty) {
          userController.gearCashBackCoins.value =
              jsonMap["data"]["result"][0]["gear_reward"];
        }

        userController.getUserDetails();
        Get.offAll(
          () => RootPage(
            popupType: product_id.value.isEmpty
                ? "workout_cashback"
                : "workout_gear_cashback",
          ),
          transition: Transition.cupertino,
        );
      }
    } catch (e, stackTrace) {
      log("error in share post $e \n", stackTrace: stackTrace);
    }
  }

  Future disposePost({
    required String feedback,
    required BuildContext context,
    bool isFromDispose = false,
  }) async {
    final payload = {
      "api_name": "sharePost",
      "user_id": userController.user.value.userId,
      "post_id": post_id.value,
      "feedback": feedback,
      "is_delete": isFromDispose == true ? 1 : 0,
      "duration":
          "${activityTotalHour.value}:${activityTotalMinute.value == 0 ? "00" : activityTotalMinute.value}",
    };

    print("dispose post payload " + payload.toString());

    try {
      var response = await ApiServices().apiPostMethod(
        apiUrl: ActivityApiEndPoints.sharePost,
        params: payload,
      );

      if (response != null) {}
    } catch (e, stackTrace) {
      log("error in dispose post $e \n", stackTrace: stackTrace);
    }
  }

  Future addActivityLog({
    required int activityId,
    required int repsCount,
    required int setsCount,
    required String selectedTime,
    required String timeFormat,
    required String trackingType,
  }) async {
    final payload = {
      "api_name": "sharePost",
      "user_id": userController.user.value.userId,
      "workout_stats": 1,
      "post_id": post_id.value,
      "activity_id": activityId,
      "reps": repsCount,
      "sets": setsCount,
      "selected_time": selectedTime,
      "time_format": timeFormat,
      "tracking_type": trackingType,
    };

    print("add log paylod " + payload.toString());

    try {
      var response = await ApiServices().apiPostMethod(
        apiUrl: ActivityApiEndPoints.addLog,
        params: payload,
      );

      if (response != null) {
        log("add log response \n $response");
        final jsonMap = json.decode(response);
        final id = jsonMap["data"]["result"][0]["individual_workout_stats_id"];
        individualActivityIds.add(id);
      }
    } catch (e, stackTrace) {
      log("error in add log $e \n", stackTrace: stackTrace);
    }
  }

  Future deleteIndividualActivity({
    required int id,
  }) async {
    final payload = {
      "api_name": "sharePost",
      "user_id": userController.user.value.userId,
      "workout_stats": 1,
      "post_id": post_id.value,
      "individual_workout_stats_id": id,
    };

    print("delete log paylod " + payload.toString());

    try {
      var response = await ApiServices().apiPostMethod(
        apiUrl: ActivityApiEndPoints.addLog,
        params: payload,
      );

      if (response != null) {
        log("delete log response \n $response");
        log(response.toString());
      }
    } catch (e, stackTrace) {
      log("error in delete log $e \n", stackTrace: stackTrace);
    }
  }

  Future getCategory({bool is_ai = false}) async {
    try {
      final payload = is_ai
          ? {
              "api_name": "getActivityList",
              "challenge_cat": 1,
              "is_ai": 1,
            }
          : {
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
      update();
      return true;
    }
  }

// getting sub category list after selection of category
  Future getSubCategoryData({int category_id = 0}) async {
    try {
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

        update(["activities"]);
        update();
        return true;
      }
    } catch (e, stackTrace) {
      log("error in get sub category list $e\n", stackTrace: stackTrace);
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
      update(["activities"]);
      return true;
    }
  }

  // for selecting each activity time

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

// selecting total time spend
  increaseTotalTime() {
    if (activityTotalMinute.value != 50 && count < 2) {
      activityTotalMinute.value = activityTotalMinute.value + 10;
    } else if (count < 2) {
      count = count + 1;
      activityTotalHour.value = "0${count}";
      activityTotalMinute.value = 00;
    } else {
      activityTotalMinute.value = 00;
    }
  }

  decreaseTotalTime() {
    if (activityTotalMinute.value != 0 && count >= 0) {
      if (count == 0 && activityTotalMinute.value == 10) {
        // not going less that 00:10
      } else {
        activityTotalMinute.value = activityTotalMinute.value - 10;
      }
    } else if (count != 0) {
      count = count - 1;
      activityTotalHour.value = "0${count}";
      activityTotalMinute.value = 50;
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

  // compressing files

  Future<XFile> compressImage(String path, String targetPath) async {
    try {
      final tmpDir = (await getTemporaryDirectory()).path;

      final target =
          '$tmpDir/${DateTime.now().millisecondsSinceEpoch}.${path.split(".").last}';

      var result = await FlutterImageCompress.compressAndGetFile(path, target,
          quality: 88, format: CompressFormat.jpeg
          // rotate: 180,
          );

      final fileeee = await getFileSize(result!.path);

      log("file size after compression $fileeee");

      print(path);
      print(result.path);

      return result;
    } catch (e) {
      log("eeee $e");
    }

    return XFile(path);
  }

  Future<String> compressVideo({required String path}) async {
    final beforeCompression = await getFileSize(path);

    log("before compression " + beforeCompression.toString());

    var mediaInfo = await VideoCompress.compressVideo(
      path,
      quality: VideoQuality.Res1280x720Quality,
      deleteOrigin: true,
      frameRate: 60,
    );

    log("video compress path ${mediaInfo!.path.toString()}");

    final size = await getFileSize(mediaInfo.path!);

    log("after compression " + size.toString());

    return mediaInfo.path.toString();
    // return path;
  }

  Future<int> getFileSize(String path) async {
    File file = File(path);
    int size = await file.length();
    return size;
  }

// upload workout proof

  Future uploadProof({
    required String path,
    required int postId,
    required int index,
    required String extension,
    required String type,
  }) async {
    var payload = {
      "api_name": "uploadWorkoutProofs",
      "user_id": userController.user.value.userId.toString(),
      "post_id": postId.toString(),
      "category": "proof",
      "index": index.toString(),
      "fileExtension": extension,
      "proof_type": type,
    };
    print("uploadproof" + payload.toString());
    try {
      final response = await ApiServices.uploadImage(
        apiUrl: ActivityApiEndPoints.uploadProof,
        path: path,
        payload: payload,
        isFiles: true,
      );
      if (response != null) {
        log(response.toString());
        final jsonRes = json.decode(response);
        final img = jsonRes["data"];
        print(img.toString());
        // log("" + uploadedProofImageList.toString());

        uploadedProofs.add(UploadedProofModel(url: img, proofType: type));

        proofIndex + 1;
        update(["proof"]);
      }
    } catch (e) {
      log("ERRRR" + e.toString());
    }
  }

  Future deleteWorkoutProof({
    required String imageUrl,
    required int postId,
  }) async {
    var payload = {
      "api_name": "uploadWorkoutProofs",
      "user_id": userController.user.value.userId.toString(),
      "category": "proof",
      "image_url": imageUrl.toString(),
      "post_id": postId.toString(),
    };
    log("uploadWorkOutproof" + payload.toString());
    try {
      final response = await ApiServices().apiPostMethod(
          apiUrl: ActivityApiEndPoints.uploadProof, params: payload);

      if (response != null) {
        log("Res" + response.toString());

        uploadedProofs.removeWhere((element) => element.url == imageUrl);

        update(["proof"]);
      }
    } catch (e) {
      log("ERRRR" + e.toString());
    }
  }

  // pick workout proof
  pickWorkoutProof(BuildContext context) async {
    // final ImagePicker picker = ImagePicker();

    // final XFile? medias = await picker.pickMedia();

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.media,
      withData: false,
      allowMultiple: false,
      allowCompression: false,
    );

    final files = result!.files[0].path;
    String ext = files!.split('.').last;

    final mimeType = await lookupMimeType(files);

    log("message_typeee" + mimeType.toString());
    if (mimeType!.startsWith('video/')) {
      LoadingHelper.showLoading("", "", "Uploading...", false);
      final compressedPath = await compressVideo(path: files);

      proofsClicked.add(ProofClicked(path: compressedPath, type: "video"));

      update(["proof"]);
      await uploadProof(
        path: compressedPath,
        postId: post_id.value,
        index: proofIndex.value,
        type: "video",
        extension: compressedPath.split(".").last,
      );
      LoadingHelper.hideLoading();
    } else {
      final CroppedFile? croppedFile = await ImageCropper().cropImage(
        sourcePath: files,
        aspectRatio: CropAspectRatio(ratioX: 1, ratioY: 1),
        aspectRatioPresets: [
          CropAspectRatioPreset.square,
          CropAspectRatioPreset.ratio3x2,
          CropAspectRatioPreset.original,
          CropAspectRatioPreset.ratio4x3,
          CropAspectRatioPreset.ratio16x9
        ],
        uiSettings: [
          AndroidUiSettings(
              toolbarTitle: 'Crop',
              toolbarColor: Colors.deepOrange,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.square,
              lockAspectRatio: false),
          IOSUiSettings(
            title: 'Crop',
            cancelButtonTitle: "Delete",
            rotateClockwiseButtonHidden: false,
          ),
          WebUiSettings(
            context: context,
          ),
        ],
      );
      log("crop_image" + croppedFile!.path.toString());
      final Directory extDir = await getTemporaryDirectory();
      final testDir = await Directory(
        '${extDir.path}/dopamine/camera',
      ).create(recursive: true);

      final String newPath =
          '${testDir.path}/${post_id.value}/${DateTime.now().millisecondsSinceEpoch}.jpg';

      final size = await getFileSize(croppedFile.path);
      log("file size before compression $size");
      final file = await compressImage(
        croppedFile.path,
        newPath,
      );
      proofsClicked.add(ProofClicked(path: file.path, type: "image"));
      update(["proof"]);
      await uploadProof(
        path: file.path,
        postId: post_id.value,
        index: proofIndex.value,
        extension: ext,
        type: "image",
      );
    }
  }

  // ai workout

  Future getAIWorkout({
    required int catId,
    required int sub_cat_id,
    required String catName,
    required String level,
    required String time,
    required int post_id,
  }) async {
    // activityType.value = "surprise_me_with_ai";
    LoadingHelper.showLoading("", "", "", true);

    final payload = {
      "api_name": "getWorkoutSuggestion",
      "user_id": userController.user.value.userId,
      "subcategory_id": sub_cat_id,
      // "category_id": catId,
      "category_name": catName,
      "post_id": post_id,
      "level": level.toLowerCase(),
      "time": time
    };

    log("getWorkoutSuggestion" + payload.toString());

    final response = await ApiServices().apiPostMethod(
      apiUrl: ActivityApiEndPoints.getAIWorkout,
      params: payload,
    );

    if (response != null) {
      log("getWorkoutSuggestion" + response.toString());
      final jsonMap = json.decode(response);

      selectedActivityModelList = List<SelectedActivityModel>.from(
        jsonMap["data"].map(
          (x) => SelectedActivityModel.fromJson(x),
        ),
      );
      log("Exc_name" + selectedActivityModelList.toString());

      LoadingHelper.hideLoading();
      update();

      // log("dataaa" + surpriseWithAiModel.first.exercises.to);
      return true;
    }
  }

  Future getProductDetailsById() async {
    is_product_loading(true);

    try {
      final payload = {
        "api_name": "getProdOnScanNLog",
        "SKU_code": product_id.value,
      };

      print("getProdOnScanNLog" + payload.toString());

      final response = await ApiServices().apiPostMethod(
        apiUrl: ActivityApiEndPoints.getProductById,
        params: payload,
      );

      if (response != null) {
        print("getProdOnScanNLog" + response.toString());
        final jsonMap = json.decode(response);
        productDetails.value = ProductDetailsModel.fromJson(jsonMap["data"]);
        is_product_loading(false);
        update();
        return true;
      }
    } catch (e, stackTrace) {
      log("error in getProdOnScanNLog $e\n", stackTrace: stackTrace);
    }
  }
}

class ProofClicked {
  ProofClicked({
    required this.path,
    required this.type,
  });

  final String path;
  final String type;
}

class UploadedProofModel {
  UploadedProofModel({required this.url, required this.proofType});

  final String proofType;
  final String url;
}

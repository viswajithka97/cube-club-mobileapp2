// ignore_for_file: avoid_print

import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../core/api_end_points/category_end_points.dart';
import '../core/api_end_points/user_end_points.dart';
import '../core/constants.dart';
import '../models/category_list_model.dart';
import '../models/get_user_activity_list.dart';
import '../models/user_model.dart';
import '../onboarding/pages/collect_user_details_page.dart';
import '../onboarding/pages/login_page.dart';
import '../post_activity/pages/widgets/earned_coins_popup.dart';
import '../root_page/pages/root_page.dart';
import '../root_page/pages/widgets/cube_welcome_popup.dart';
import '../root_page/pages/widgets/welcome_popup.dart';
import '../utils/api_services.dart';
import '../utils/common_widgets.dart';
import '../utils/global.dart';
import '../warranty_flow/model/my_products_model.dart';

class UserController extends GetxController {
  var otp = ''.obs;
  var fullName = ''.obs;
  var profileUrl = ''.obs;
  var isLoading = false.obs;
  var categoryIds = <int>[].obs;
  var user = UserModel().obs;
  var categoryList = <CategoryListModel>[].obs;
  var userActivityList = <GetActivityList>[].obs;

  // for showing workout cashback popup

  var earnedCoins = 0.obs;
  var userTotalCoins = 0.obs;

  // show product popup

  List<MyproductsModel> myproductsModel = [];

  var deviceType = 'android';

  int lastIndex = 0;
  int selectedIndex = 0;

  String appVersion = '1.0.0';

  // verify otp api
  Future verifyOTP(params) async {
    try {
      final response = await ApiServices()
          .apiPostMethod(apiUrl: UserEndPoints.verifyOtp, params: params);
      final jsonMap = json.decode(response);
      log(jsonMap["data"].toString());
      final value = await UserModel.fromJson(jsonMap["data"]);

      user.value = value;
      if (value.userId != null) {
        GetStorage storage = GetStorage();
        storage.write('jwt', value.token.toString());
        storage.write('user_id', value.userId.toString());
        storage.write('isLoggedin', true);
        getDeviceDetails();

        if (user.value.isNewuser == 1) {
          Get.off(() => const CollectUserDetailsPage());
        } else {
          Get.offAll(() => const RootPage());
        }
      } else {
        Get.offAll(() => const LoginPage());
      }
      return user.value;
    } catch (e, stackTrace) {
      print('Error in verifyOtp =>:: $e  \nStackTrace: $stackTrace');
    }
  }

  void getDeviceDetails() async {
    if (Platform.isAndroid) {
      deviceType = 'android';
    } else {
      deviceType = 'iOS';
    }
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appVersion = '${packageInfo.version}+${packageInfo.buildNumber}';
    FirebaseMessaging.instance.getToken().then((value) => {
          if (value != null)
            {saveDeviceFirebaseToken(value, deviceType, appVersion)}
          else
            {print('token not found')}
        });
  }

  Future getUserDetails() async {
    try {
      // if (isNotFirstTime == false) {
      // }
      GetStorage getStorage = GetStorage();
      var userId = getStorage.read('user_id');
      print("UserId ::=> ${userId.toString()}");

      var payload = {
        "user_id": userId,
        "api_name": "getUserDetails",
      };
      log("user details payload $payload");

      final response = await ApiServices()
          .apiPostMethod(apiUrl: UserEndPoints.getUserDetails, params: payload);
      // var response = await UserServices.getUserDetailsAPI(payload);

      if (response != null) {
        final jsonMap = json.decode(response);
        // if (jsonMap['success'] == true) {
        user.value = UserModel.fromJson(jsonMap['data']);
        // }
        return user.value;
      }
    } catch (e, stackTrace) {
      print('Error in get User Detatils =>:: $e  \nStackTrace: $stackTrace');
    }
  }

  Future addUserDetails(Map<String, Object?> payload) async {
    try {
      final response = await ApiServices().apiPostMethod(
          apiUrl: UserEndPoints.editUserDetails, params: payload);
      log(response);
    } catch (e) {
      log("$e");
    }
  }

  Future getUserConfig() async {
    // try {
    //   GetStorage storage = GetStorage();
    //   var payload = {
    //     "api_name": "getUserConfig",
    //     "user_id": storage.read('user_id'),
    //   };
    //   log("value3$payload");

    //   var response = await UserServices.getUserConfigAPI(payload);
    //   log("payload$response");
    //   if (response != null) {
    //     userConfig.value = response;
    //     log("value3 ${response.toJson()}");

    //     return true;
    //   } else {
    //     return false;
    //   }
    // } catch (e, stackTrace) {
    //   print('Error in userController =>:: $e  \nStackTrace: $stackTrace');
    // }
  }

  void saveDeviceFirebaseToken(
      String token, String platform, String appVersion) async {
    try {
      var payload = {
        "user_id": user.value.userId,
        "api_name": "updateFirebaseID",
        "firebase_id": token,
        "platform": platform,
        "app_version": appVersion
      };
      print(payload);
      var response = await ApiServices().apiPostMethod(
        apiUrl: UserEndPoints.saveDeviceToken,
        params: payload,
      );
      if (response != null) {
        log(response);
        print('token added');
      } else {
        print('token saving error');
      }
    } catch (e, stackTrace) {
      print('Error in save device token =>:: $e  \nStackTrace: $stackTrace');
    }
  }

  Future uploadProfilePic() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image, allowMultiple: false, allowCompression: true,
        // allowedExtensions: ['jpg', 'png', 'jpeg'],
      );

      if (result != null) {
        log(result.paths.first.toString());
        CroppedFile? croppedFile = await ImageCropper().cropImage(
          sourcePath: result.paths.first.toString(),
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
                initAspectRatio: CropAspectRatioPreset.original,
                lockAspectRatio: false),
            IOSUiSettings(
              title: 'Crop',
            ),
          ],
        );
        log("crop_image" + croppedFile!.path.toString());
        LoadingHelper.showLoading('Uploading...',
            'Please wait while we upload your profile picture.');

        var payload = {
          "api_name": "uploadProfileImage",
          "user_id": user.value.userId.toString(),
        };
        ApiServices.uploadImage(
          path: croppedFile.path,
          payload: payload,
          apiUrl: UserEndPoints.uploadProfilePic,
        ).then((value) {
          log(value);
          final jsonMap = json.decode(value);
          profileUrl.value = jsonMap["data"]["url"];
          LoadingHelper.hideLoading();
        });
      } else {
        LoadingHelper.hideLoading();
      }
      LoadingHelper.hideLoading();
    } catch (e, stackTrace) {
      log("error in uploading profile pic $e\n", stackTrace: stackTrace);
    }
  }

  Future deleteUserAccount(payload) async {
    // try {
    //   var response = await UserServices.disableUserAccount(payload);
    //   if (response != null) {
    //     return response;
    //   }
    // } catch (e, stackTrace) {
    //   print('Error in userController =>:: $e  \nStackTrace: $stackTrace');
    // }
  }

  void doCategoryMultiSelection(int exp) async {
    if (categoryIds.contains(exp)) {
      categoryIds.remove(exp);
      update();
    } else {
      if (categoryIds.length < 3) {
        categoryIds.add(exp);
        update();
      } else {
        createSnackBar("Maximum 3 Selections are allowed");
      }
    }
  }

  Future<void> getCategoryList() async {
    try {
      var payload = {
        "api_name": "getCategoryList",
      };
      isLoading(true);
      var response = await ApiServices().apiPostMethod(
        apiUrl: CategoryEndPoins.getCategoryList,
        params: payload,
      );
      if (response != null) {
        final jsonMap = json.decode(response);

        categoryList.value = List<CategoryListModel>.from(
          jsonMap["data"].map(
            (x) => CategoryListModel.fromJson(x),
          ),
        );
      }
      log(response.toString());
      isLoading(false);
    } catch (e, stackTrace) {
      log("error in fetching categories $e\n", stackTrace: stackTrace);
    } finally {
      isLoading(false);
    }
  }

  Future<void> getUserActivityList() async {
    try {
      var payload = {
        "api_name": "getUserActivities",
        "user_id": user.value.userId,
      };
      log("getUserActivities payload " + payload.toString());
      var response = await ApiServices().apiPostMethod(
        apiUrl: UserEndPoints.getUserActivities,
        params: payload,
      );
      if (response != null) {
        log("getUserActivities " + response.toString());
        final jsonMap = json.decode(response);

        userActivityList.value = List<GetActivityList>.from(
          jsonMap["data"].map(
            (x) => GetActivityList.fromJson(x),
          ),
        );
      }
      log(response.toString());
    } catch (e, stackTrace) {
      log("error in fetching getuseractivites $e\n", stackTrace: stackTrace);
    }
  }

  Future cancelDeleteRequest() async {
    // try {
    //   var payload = {
    //     "user_id": user.value.userId,
    //     "api_name": "cancelDeleteAccountRequest",
    //   };
    //   log(payload.toString());
    //   isLoading(true);
    //   var response = await UserServices.cancelDeleteRequest(payload);
    //   if (response != null) {
    //     return response;
    //   }
    // } catch (e, stackTrace) {
    //   print('Error in userController =>:: $e  \nStackTrace: $stackTrace');
    // } finally {
    //   isLoading(false);
    // }
  }

  Future createEventlog(payload, isJwts) async {
    // try {
    //   var response = await ApiServices().apiPostMethod(
    //       apiUrl: "/api/v1/dopamine/createEventlog", params: payload);
    //   if (response != null) {
    //     return true;
    //   }
    // } catch (e, stackTrace) {
    //   print('Error in userController =>:: $e  \nStackTrace: $stackTrace');
    // } finally {}
  }

  void createSnackBar(String message) {
    final snackBar = SnackBar(
      behavior: SnackBarBehavior.floating,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      duration: const Duration(milliseconds: 800),
      content: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(message),
        ],
      ),
      backgroundColor: primaryBGBlack,
    );
    ScaffoldMessenger.of(Get.context!).showSnackBar(snackBar);
  }

  Future showWelcomePopup(
      {required String popupType, required BuildContext context}) async {
    log("showPopUpForCube called");
    try {
      GetStorage getStorage = GetStorage();
      var userId = getStorage.read('user_id');
      var payload = {
        "api_name": "showPopUpForCube",
        "user_id": userId,
      };
      log(payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: UserEndPoints.showProductPopup,
        params: payload,
      );
      if (response != null) {
        log("getMyProducts_res" + response.toString());
        final jsonMap = json.decode(response);
        myproductsModel = List<MyproductsModel>.from(
          jsonMap["data"].map(
            (x) => MyproductsModel.fromJson(x),
          ),
        );

        if (popupType == "workout_cashback") {
          // showing coins earned popup after doing activity
          if (earnedCoins.value != 0) {
            earnedCoinsPopup(
              context: context,
              earned_coins: earnedCoins.value,
              total_coins: userTotalCoins.value,
            );
          }
        } else if (popupType != "" && myproductsModel.isNotEmpty) {
          // new user + claime warranty popup
          showWelome_ProductPopup(
            myproductsModel: myproductsModel,
            popupType: "cube+welcome",
          );
        } else if (myproductsModel.isNotEmpty) {
          // show product claim cashback popup
          showWelome_ProductPopup(
            myproductsModel: myproductsModel,
            popupType: "product",
          );
        } else if (popupType == "welcome") {
          // new user
          welcomePopup(context);
        }
        update();
        return true;
      }
    } catch (e) {}
  }

  logOutFun() {
    log("loggin out");
    Get.back();
    GetStorage storage = GetStorage();

    Get.deleteAll(force: true);
    Get.reloadAll(force: true);

    storage.erase();

    GlobalBindings().dependencies();
    Get.offAll(() => const LoginPage());
  }
}

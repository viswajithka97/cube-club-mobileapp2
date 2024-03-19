import 'dart:convert';
import 'dart:developer';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/api_services.dart';
import '../../utils/common_widgets.dart';
import '../models/available_coupons_model.dart';
import 'claimed_coupon_model.dart';

class CouponController extends GetxController {
  final userController = Get.find<UserController>();
  List<AvailableCouponsModel> couponsModelList = [];
  List<ClaimedCouponModel> claimedCouponsModel = [];
  var addedEmail = "".obs;

  Future getAvailableCoupons() async {
    try {
      log("user id" + userController.user.value.userId.toString());
      final payload = {
        // "api_name": "getChallengeList",
        "user_id": userController.user.value.userId,
      };
      log(payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: "/api/v1/cubeclub/getDiscountCodes",
        params: {},
      );

      print(response);
      if (response != null) {
        final jsonMap = json.decode(response);
        couponsModelList = List<AvailableCouponsModel>.from(
            jsonMap["data"]!.map((x) => AvailableCouponsModel.fromJson(x)));

        update();
        return true;
      }
    } catch (e, stackTrace) {
      log("getDiscountCodes " + e.toString(), stackTrace: stackTrace);
    }
  }

  addEmail({required String email}) async {
    final userController = Get.find<UserController>();
    var payload = {
      "user_id": userController.user.value.userId.toString(),
      "api_name": "editProfile",
      "email": email,
    };
    userController.addUserDetails(payload).then((value) {
      final jsonMap = json.decode(value);
      if (jsonMap["status"] == 0) {
        log(jsonMap["msg"]);
        return showDialog(
          context: Get.context!,
          builder: (BuildContext context) {
            return WarningDialog(
              description: jsonMap["msg"],
              btnTitle: 'Ok',
              onTap: () {
                Navigator.of(context).pop();
              },
            );
          },
        );
      } else {
        var eventLogPayload = {
          "api_name": "createEventlog",
          "module": "onboarding_customer",
          "sub_module": "about_you",
          "type": "completed",
          "user_id": userController.user.value.userId,
        };
        userController.createEventlog(eventLogPayload, true);
        userController.getUserDetails();
      }
    });
  }

  redeemCoupon({
    required int id,
    required String title,
    required String coupon_title,
    required String endsAt,
    required int redeem_value,
    required String product_name,
    required String value_type,
    required String value,
    required String collection_name,
  }) async {
    LoadingHelper.showLoading("", "", "", true);
    try {
      final payload = {
        // "api_name": "redeemCoupon",
        // "user_id": userController.user.value.userId,
        "user": {
          "email": addedEmail.value == ""
              ? userController.user.value.email
              : addedEmail.value,
          "user_id": userController.user.value.userId,
        },
        "discount": {
          "id": id,
          "coupon_title": coupon_title,
          "title": title,
          "prerequisite_customer_ids": [],
          "redeem_value": redeem_value,
          "product_name": product_name,
          "value_type": value_type,
          "value": value,
          "collection_name": collection_name,
          "ends_at": endsAt,
        },
      };

      log("payload" + payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: "/api/v1/cubeclub/redeemCoupon",
        params: payload,
      );

      print(response);
      if (response != null) {
        LoadingHelper.hideLoading();

        log("redeemCoupon" + response);
        userController.getUserDetails();

        getAvailableCoupons();
        update();
        return true;
      }
    } catch (e, stackTrace) {
      log("redeemCoupon " + e.toString(), stackTrace: stackTrace);
    }
  }

  getClaimedCoupons() async {
    try {
      log("user id" + userController.user.value.userId.toString());
      final payload = {
        // "api_name": "getChallengeList",
        "user_id": userController.user.value.userId,
      };
      log(payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: "/api/v1/cubeclub/getDiscountCodes",
        params: payload,
      );

      print(response);
      if (response != null) {
        final jsonMap = json.decode(response);
        claimedCouponsModel = List<ClaimedCouponModel>.from(jsonMap["data"]
                ["your_codes"]!
            .map((x) => ClaimedCouponModel.fromJson(x)));

        update(["claimed"]);
        return true;
      }
    } catch (e, stackTrace) {
      log("getClaimedCodes " + e.toString(), stackTrace: stackTrace);
    }
  }

  String extractDate(String datetimeStr) {
    DateTime dateTime = DateTime.parse(datetimeStr);
    return "${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}";
  }
}

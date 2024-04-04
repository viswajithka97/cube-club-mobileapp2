import 'dart:convert';
import 'dart:developer';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/api_end_points/warranty_end_points.dart';
import 'package:Dopamine.fit/warranty_flow/model/channel_list_model.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/api_services.dart';
import '../model/full_product_model.dart';
import '../model/my_products_model.dart';
import '../model/product_videos_model.dart';
import '../model/workout_video_model.dart';

class CubeWarrantyController extends GetxController {
  List<FullProductListModel> fullProductListModel = [];
  List<FullProductListModel> searchProductListModel = [];
  List<ProductVideos> productVideos = [];
  List<WorkoutVideos> workoutVideos = [];

  var channelList = ChannelListModel().obs;

  List<MyproductsModel> myproductsModel = [];
  final userController = Get.find<UserController>();

  var selectedValue = "".obs;
  var sku_code = "".obs;
  var ean_code = "".obs;

  // workoutVideoLink

  String workout_video_link = "";

  // qr link
  var qrCodeLink = "".obs;

  bool containsFAQ = false;
  bool containsDemo = false;
  bool containsPromo = false;

  // text controllers

  final productNameController = TextEditingController();
  final channelTextController = TextEditingController();

  FilePickerResult? result;
  bool is_loading = true;

  Future getMyProducts() async {
    var payload = {
      "api_name": "userProdInvoice",
      "user_id": userController.user.value.userId,
      "is_fetch": 1,
      "is_mobile": 1,
    };
    log("getMyProducts+payload" + payload.toString());
    update();
    try {
      final response = await ApiServices().apiPostMethod(
        apiUrl: WarrantyEndPoinst.getMyProducts,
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
        is_loading = false;
        update();
      }
    } catch (e, stackTrace) {
      log("error in get my products $e \n", stackTrace: stackTrace);
    }
  }

  Future getAllProducts() async {
    var payload = {
      "api_name": "addProductDetails",
      "is_mobile": 1,
    };
    log(payload.toString());
    update();
    try {
      final response = await ApiServices().apiPostMethod(
        apiUrl: WarrantyEndPoinst.getAllProducts,
        params: payload,
      );
      if (response != null) {
        log(response.toString());
        final jsonMap = json.decode(response);
        fullProductListModel = List<FullProductListModel>.from(
          jsonMap["data"].map(
            (x) => FullProductListModel.fromJson(x),
          ),
        );
        searchProductListModel = fullProductListModel;
        update(["viewProducts"]);
      }
    } catch (e, stackTrace) {
      log("error in get all products $e \n", stackTrace: stackTrace);
    }
  }

  Future getChannelList() async {
    var payload = {
      "api_name": "getProductDetails",
    };
    log(payload.toString());
    update();
    try {
      final response = await ApiServices().apiPostMethod(
        apiUrl: WarrantyEndPoinst.getChannelList,
        params: payload,
      );
      if (response != null) {
        log(response.toString());
        final jsonMap = json.decode(response);
        channelList.value = ChannelListModel.fromJson(jsonMap["data"]);
        ;
        update(["channel-list"]);
      }
    } catch (e, stackTrace) {
      log("error in get channel list $e \n", stackTrace: stackTrace);
    }
  }

  Future addProductDetails() async {
    var payload = {
      "api_name": "uploadProdInvoice",
      "user_id": userController.user.value.userId.toString(),
      "sku_code": sku_code.value,
      "ean_code": ean_code.value,
      "channel": channelTextController.text,
    };
    log(payload.toString());
    try {
      final response = await ApiServices().apiPostMethod(
        apiUrl: WarrantyEndPoinst.addProductDetails,
        params: payload,
      );
      if (response != null) {
        log("add product response \n $response");
        getMyProducts();
      }
    } catch (e, stackTrace) {
      log("error in add product for warranty $e \n", stackTrace: stackTrace);
    }
  }

  Future getProductVideos({required String ean_code}) async {
    var payload = {
      "api_name": "getProductVideos",
      "EAN_code": ean_code,
    };
    log("getProductVideos+payload" + payload.toString());
    try {
      final response = await ApiServices().apiPostMethod(
        apiUrl: WarrantyEndPoinst.getProductVideos,
        params: payload,
      );
      if (response != null) {
        log("getMyProducts_res" + response.toString());
        final jsonMap = json.decode(response);

        productVideos = List<ProductVideos>.from(
          jsonMap["data"].map(
            (x) => ProductVideos.fromJson(x),
          ),
        );

        for (var product in jsonMap['data']) {
          if (product['video_type'] == 'FAQ') {
            containsFAQ = true;
          } else if (product['video_type'] == 'Demo') {
            containsDemo = true;
          } else if (product['video_type'] == 'Promo') {
            containsPromo = true;
          }
        }

        update(["videos"]);
      }
    } catch (e, stackTrace) {
      log(
        "error in get product videos with eancode  $e \n",
        stackTrace: stackTrace,
      );
    }
  }

  Future getWorkoutVideos(
      {required String ean_code, required String sku_code}) async {
    var payload = {
      "api_name": "getProductVideos",
      "EAN_code": ean_code,
      "SKU_code": sku_code
    };
    log("getProductVideos+payload" + payload.toString());
    try {
      final response = await ApiServices().apiPostMethod(
        apiUrl: WarrantyEndPoinst.getWorkoutVideo,
        params: payload,
      );
      if (response != null) {
        log("getMyProducts_res" + response.toString());
        final jsonMap = json.decode(response);

        workoutVideos = List<WorkoutVideos>.from(
          jsonMap["data"].map(
            (x) => WorkoutVideos.fromJson(x),
          ),
        );

        update(["workout-videos"]);
      }
    } catch (e, stackTrace) {
      log(
        "error in get getProductVideos with ean_code/sku_code  $e \n",
        stackTrace: stackTrace,
      );
    }
  }
}

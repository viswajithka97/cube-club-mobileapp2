import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:Dopamine.fit/utils/common_widgets.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../core/constants.dart';
import '../onboarding/pages/login_page.dart';
import 'global.dart';

class ApiServices {
  static var client = Dio(BaseOptions(
    baseUrl: BASE_URL,
    responseType: ResponseType.plain,
    validateStatus: (status) => true,
  ));

  Future apiPostMethod(
      {required String apiUrl,
      required Map<String, dynamic> params,
      bool isHeadersDisabled = false}) async {
    log("api url + $BASE_URL$apiUrl");
    GetStorage storage = GetStorage();
    String jwt = storage.read('jwt') ?? "";
    Map<String, String> headers = {
      'Authorization': 'Bearer $jwt',
      'Content-Type': 'application/json',
    };
    Map<String, String> disabledHeaders = {
      'Content-Type': 'application/json',
    };
    try {
      final response = await client.post(
        apiUrl,
        data: json.encode(params),
        options:
            Options(headers: isHeadersDisabled ? disabledHeaders : headers),
      );
      log("Status Code: ${response.statusCode}");
      log("Status Code: ${response.statusMessage}");
      log("Status Code: ${response.data}");
      final data = json.decode(response.data);

      final status_msg = data["msg"].toString();

      if (status_msg == "otp incorrect.") {
        log("otp incorrect");
        return showDialog(
          context: Get.context!,
          builder: (BuildContext context) {
            return WarningDialog(
              description: 'OTP verification failed, please try again',
              btnTitle: 'okay',
              onTap: () {
                Get.back();
              },
            );
          },
        );
      } else if (response.statusCode == 200) {
        return response.data.toString();
      } else if (response.statusCode == 404) {
        return _logOutFn();
      } else if (response.statusCode == 401) {
        log("token dosen't exist");
        return _logOutFn();
      }
    } catch (e, stackTrace) {
      log("error in api services  $apiUrl $e \n", stackTrace: stackTrace);
    }
  }

  Future<dynamic>? _logOutFn() {
    GetStorage storage = GetStorage();

    Get.deleteAll(force: true);
    Get.reloadAll(force: true);

    storage.erase();

    GlobalBindings().dependencies();
    return Get.offAll(() => const LoginPage());
  }

  static Future uploadImage({
    required String path,
    required Map<String, String> payload,
    required String apiUrl,
    bool isFiles = false,
  }) async {
    String url = BASE_URL + apiUrl;
    log(url);
    GetStorage storage = GetStorage();
    String jwt = storage.read('jwt');
    Map<String, String> headers = {
      'Authorization': 'Bearer $jwt',
    };
    try {
      // LoadingHelper.showLoading('Loading', 'Uploading');
      var request = http.MultipartRequest('POST', Uri.parse(url));
      log(request.toString());
      request.headers.addAll(headers);
      if (isFiles == true) {
        request.files.add(await http.MultipartFile.fromPath('files', path));
      } else {
        request.files.add(await http.MultipartFile.fromPath('file', path));
      }
      request.fields.addAll(payload);
      http.StreamedResponse response = await request.send();
      // LoadingHelper.hideLoading();
      return response.stream.bytesToString();
    } catch (e, stackTrace) {
      log('Error in $url =>:: $e  \nStackTrace: $stackTrace');
      return false;
    }
  }

  Future uploadChatmedia({
    required String endpoint,
    required String path,
    required payload,
  }) async {
    GetStorage storage = GetStorage();
    String jwt = storage.read('jwt') ?? '';
    String url = BASE_URL + endpoint;
    log(url);
    Map<String, String> headers = {
      'Authorization': 'Bearer $jwt',
    };
    try {
      // LoadingHelper.showLoading();
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(headers);
      request.files.add(await http.MultipartFile.fromPath('file', path));
      request.fields.addAll(payload);
      http.StreamedResponse response = await request.send();
      // LoadingHelper.hideLoading();

      return response.stream.bytesToString();
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('Error in $url =>:: $e  \nStackTrace: $stackTrace');
      }
    }
  }
}

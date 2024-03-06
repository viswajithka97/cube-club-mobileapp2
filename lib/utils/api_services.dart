import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:cubeclubapp/utils/constants.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  static var client =
      Dio(BaseOptions(baseUrl: BASE_URL, responseType: ResponseType.plain));

  Future apiPostMethod({
    required String apiUrl,
    required Map<String, dynamic> params,
  }) async {
    GetStorage storage = GetStorage();
    String jwt = storage.read('jwt') ?? "";
    Map<String, String> headers = {
      'Authorization': 'Bearer $jwt',
      'Content-Type': 'application/json',
    };

    try {
      final response = await client.post(apiUrl,
          data: json.encode(params), options: Options(headers: headers));
      log("Status Code: ${response.statusCode}");
      log("response ${response.data}");
      if (response.statusCode == 200) {
        return response.data.toString();
      } else {
        return false;
      }
    } catch (e, stackTrace) {
      log("error in $apiUrl $e$stackTrace");
    }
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

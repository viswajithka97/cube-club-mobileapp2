import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rive/rive.dart';

import '../../core/api_end_points/connect_sdk_end_points.dart';
import '../../core/asset_images.dart';
import '../../utils/api_services.dart';
import '../models/complete_weight_data_model.dart';
import '../models/data_send_model.dart';
import '../models/weight_data_model.dart';
import '../models/weight_data_model_android.dart';

class ConnectSDKController extends GetxController {
  static const platform = MethodChannel('flutter/dopamine');

  var completeWeightData = <CompleteWeightDataModel>[];
  Map<String, dynamic> data = {};
  double end_value = 0;
  bool isConnected = false;
  var is_checking = false.obs;
  var is_logged = false.obs;
  var is_refreshed = false.obs;
  StateMachineController? riveController;
  SMIInput<bool>? triggerInput;
  final userController = Get.find<UserController>();
  var weightData = WeightDataModel().obs;
  var weightDataAndroid = WeightDataAndroidModel().obs;
  var weightDataios = WeightDataModel().obs;

  @override
  void onInit() {
    super.onInit();
    loadRive();
  }

  Future checkBluetoothPermission() async {
    // Request permissions
    await [
      Permission.bluetooth,
      Permission.bluetoothConnect,
      Permission.bluetoothScan,
      Permission.location,
      Permission.nearbyWifiDevices,
      Permission.bluetoothAdvertise,
    ].request();

    // Check if all permissions are granted
  }

  loadRive() async {
    rootBundle.load(RiveAssets.weight_scale_rive).then(
      (data) async {
        final file = RiveFile.import(data);
        final artboard = file.mainArtboard;
        riveController =
            StateMachineController.fromArtboard(artboard, 'weight_scale');

        if (riveController != null) {
          artboard.addController(riveController!);
          update(["rive_animation"]);
        }
      },
    );
  }

  controlRive({required String triggerName}) async {
    if (riveController != null) {
      triggerInput = riveController!.findInput<bool>(triggerName);

      triggerInput!.value = true;
      update(["rive_animation"]);
    }
  }

  connectWeightScale() async {
    checkBluetoothPermission();
    is_checking(true);
    log("called");
    end_value = 0;
    update(["count"]);
    try {
      controlRive(triggerName: "Start");
      final sendData = ScaleSendModel(
        age: userController.user.value.age!,
        height: int.parse(userController.user.value.height),
        gender:
            userController.user.value.gender!.toLowerCase() == "male" ? 1 : 2,

        // siddhesh data
        // age: 28,
        // height: 179,
        // gender: 1,

        // ameer data
        // age: 27,
        // height: 169,
        // gender: 1,
      ).toMap();
      final type = Platform.isAndroid
          ? "weight_scan_start"
          : is_refreshed.value
              ? 'refresh'
              : 'weight_scan_start';

      print("method channel type $type");
      await platform
          .invokeMethod(
        type,
        sendData,
      )
          .then((result) {
        final json = jsonDecode(result);
        if (Platform.isAndroid) {
          log("weight scale data \n$result");

          weightDataAndroid.value = WeightDataAndroidModel.fromJson(json);
          end_value = weightDataAndroid.value.actualWeight!;

          data = WeightDataModel(
            vwc: weightDataAndroid.value.bodyFatData!.vwc.toString(),
            physicalAge:
                weightDataAndroid.value.bodyFatData!.bodyAge.toString(),
            rom: weightDataAndroid.value.bodyFatData!.rom.toString(),
            weight: weightDataAndroid.value.actualWeight,
            bmi: weightDataAndroid.value.bodyFatData!.bmi.toString(),
            sfr: weightDataAndroid.value.bodyFatData!.sfr.toString(),
            uvi: weightDataAndroid.value.bodyFatData!.uvi.toString(),
            pp: weightDataAndroid.value.bodyFatData!.pp.toString(),
            bm: weightDataAndroid.value.bodyFatData!.bm.toString(),
            bmr: weightDataAndroid.value.bodyFatData!.bmr.toString(),
            bfr: weightDataAndroid.value.bodyFatData!.bfr.toString(),
          ).toMap();
          weightData.value = WeightDataModel.fromJson(data);
          update(["count"]);
        } else {
          log("weight scale data \n$json");
          weightDataios.value = WeightDataModel.fromJson(json);
          end_value = weightDataios.value.weight!;
          data = WeightDataModel(
            vwc: weightDataios.value.vwc.toString(),
            physicalAge: weightDataios.value.physicalAge.toString(),
            rom: weightDataios.value.rom.toString(),
            weight: weightDataios.value.weight,
            bmi: weightDataios.value.bmi.toString(),
            sfr: weightDataios.value.sfr.toString(),
            uvi: weightDataios.value.uvi.toString(),
            pp: weightDataios.value.pp.toString(),
            bm: weightDataios.value.bm.toString(),
            bmr: weightDataios.value.bmr.toString(),
            bfr: weightDataios.value.bfr.toString(),
          ).toMap();
          weightData.value = WeightDataModel.fromJson(data);
          update(["count"]);
        }
        is_checking(false);
        is_refreshed(true);
        is_logged(false);
        isConnected = true;
        update(["value"]);
        update(["connect"]);
        controlRive(triggerName: "Stop");
        log('fetchData $result');
      });
    } on PlatformException catch (e, stackTrace) {
      log("error while fetching data platform exception  $e ",
          stackTrace: stackTrace);
    } catch (e, stackTrace) {
      log("error while fetching data $e \n", stackTrace: stackTrace);
    }
  }

  Future createSdkTrack() async {
    try {
      var params = isConnected
          ? {
              "user_id": userController.user.value.userId,
              "api_name": "createTrackUser",
              "tracker_type": "scale",
              "data": data,
            }
          : {
              "user_id": userController.user.value.userId,
              "api_name": "createTrackUser",
              "tracker_type": "scale",
              "data": data,
              "is_add": 1,
            };

      log("add track data " + params.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: ConnectSdkEndPoints.addSdkData,
        params: params,
      );

      log(response.toString());
      if (response != null) {
        is_logged(true);
        userController.createSnackBar("Weight data successfully added!");
      }
      return false;
    } catch (e, stackTrace) {
      log("error while adding track data $e \n", stackTrace: stackTrace);
    }
  }

  Future getTrackData() async {
    try {
      var params = {
        "user_id": userController.user.value.userId,
        "api_name": "createTrackUser",
        "tracker_type": "scale",
        "is_fetch": 1,
      };

      log(params.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: ConnectSdkEndPoints.addSdkData,
        params: params,
      );

      if (response != null) {
        log("get track data " + response.toString());
        final jsonMap = json.decode(response);

        if (jsonMap["data"] != []) {
          weightData.value =
              WeightDataModel.fromJson(jsonMap["data"][0]["data"]);
          isConnected = true;

          end_value = weightData.value.weight!;
          update(["value"]);
          update(["connect"]);
          return true;
        }
      }
      return false;
    } catch (e, stackTrace) {
      log("error in get track data => $e \n", stackTrace: stackTrace);
    }
  }

  Future getFullTrackData() async {
    try {
      var params = {
        "user_id": userController.user.value.userId,
        "api_name": "createTrackUser",
        "tracker_type": "scale",
        "is_fetch": 2,
      };

      log(params.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: ConnectSdkEndPoints.addSdkData,
        params: params,
      );

      if (response != null) {
        log("get full track data " + response.toString());
        final jsonMap = json.decode(response);

        completeWeightData = List<CompleteWeightDataModel>.from(
          jsonMap["data"].map(
            (x) => CompleteWeightDataModel.fromJson(x),
          ),
        );

        update(["complete_weight_data"]);
        return true;
      }
      return false;
    } catch (e, stackTrace) {
      log("error in get full track data => $e \n", stackTrace: stackTrace);
    }
  }
}

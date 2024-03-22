import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rive/rive.dart';

import '../../core/asset_images.dart';
import '../models/data_send_model.dart';
import '../models/weight_data_model.dart';
import '../models/weight_data_model_android.dart';

class ConnectSDKController extends GetxController {
  final userController = Get.find<UserController>();
  static const platform = MethodChannel('flutter/dopamine');
  bool isConnected = false;

  var weightDataios = WeightDataiOsModel().obs;
  var weightDataAndroid = WeightDataAndroidModel().obs;

  StateMachineController? riveController;
  SMIInput<bool>? triggerInput;
  double end_value = 70;

  checkBluetoothPermission() async {
    await [
      Permission.bluetooth,
      Permission.bluetoothConnect,
      Permission.bluetoothScan,
      Permission.location,
      Permission.nearbyWifiDevices,
    ].request();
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
    end_value = 0;
    update(["count"]);
    controlRive(triggerName: "Start");
    try {
      final sendData = ScaleSendModel(
        age: userController.user.value.age!,
        height: int.parse(userController.user.value.height),
        gender: userController.user.value.gender == "male" ? 1 : 2,
      ).toMap();
      await platform
          .invokeMethod(
        'start',
        sendData,
      )
          .then((result) {
        final json = jsonDecode(result);
        if (Platform.isAndroid) {
          // final finalWeight = json['actualWeight'];
          // final unit = json['weightUnit'];
          // data = "$finalWeight $unit" "${json.toString()}";
          log("weight scale data \n$result");

          weightDataAndroid.value = WeightDataAndroidModel.fromJson(json);
          end_value = weightDataAndroid.value.actualWeight!;
          update(["count"]);
        } else {
          log("weight scale data \n$json");
          weightDataios.value = WeightDataiOsModel.fromJson(json);
          end_value = weightDataios.value.weight!;
          update(["count"]);

          // data = result.toString();
        }
        isConnected = true;
        update(["connect"]);
        controlRive(triggerName: "Stop");
        log('fetchData $result');
      });
    } on PlatformException catch (e) {
      print(e);
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadRive();
  }
}

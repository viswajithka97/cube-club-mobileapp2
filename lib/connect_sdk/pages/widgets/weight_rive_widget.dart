import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart' as rv;

import '../../../core/asset_images.dart';
import '../../controller/connect_sdk_controller.dart';

class WeightRiveWidget extends StatelessWidget {
  const WeightRiveWidget({
    required this.connectSdkController,
  });

  final ConnectSDKController connectSdkController;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ConnectSDKController>(
      id: "rive_animation",
      builder: (controller) {
        return SizedBox(
          width: Get.width,
          child: AspectRatio(
            aspectRatio: 1 / 1,
            child: rv.RiveAnimation.asset(
              RiveAssets.weight_scale_rive,
              controllers: [
                connectSdkController.riveController!,
              ],
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }
}

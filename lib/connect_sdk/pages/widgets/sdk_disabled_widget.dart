import 'package:Dopamine.fit/connect_sdk/controller/connect_sdk_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import 'weight_show_widget.dart';

class SDKDisableWidget extends StatelessWidget {
  final sdkController = Get.find<ConnectSDKController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Obx(() => Text(
              sdkController.is_checking.value
                  ? "Checking Weight"
                  : "No Active Devices",
              style: TextStyle(
                color: kblack.withOpacity(0.3),
                fontWeight: FontWeight.w600,
                fontSize: 14,
                letterSpacing: -0.4,
              ),
            )),
        kheight4,
        WeightCountWidget(),
        kheight8,
        Text(
          "Kg",
          style: TextStyle(
            color: kwhite,
            fontWeight: FontWeight.w700,
            fontSize: 14,
            letterSpacing: -0.4,
          ),
        ),
      ],
    );
  }
}

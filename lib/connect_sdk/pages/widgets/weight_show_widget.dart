import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../controller/connect_sdk_controller.dart';

class WeightCountWidget extends StatelessWidget {
  const WeightCountWidget();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ConnectSDKController>(
      id: "count",
      builder: (controller) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            kwidth10,
            Text(
              // begin: 0,
              // end: controller.end_value,
              // duration: Duration(seconds: 3),
              // separator: '.',
              controller.end_value.toString(),
              style: TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.w700,
                color: kblack,
                fontFamily: poppinsFont,
                letterSpacing: -0.4,
              ),
            ),
            kwidth8,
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
      },
    );
  }
}

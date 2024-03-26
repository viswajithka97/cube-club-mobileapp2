import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/constants.dart';
import '../../../utils/common_widgets.dart';
import '../../controller/connect_sdk_controller.dart';

class ConnectSdkWidget extends StatelessWidget {
  const ConnectSdkWidget({
    required this.connectSdkController,
  });

  final ConnectSDKController connectSdkController;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Gap(200),
        Text(
          "Do you own a Smart Device ?",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24,
            letterSpacing: -0.2,
            fontFamily: poppinsFont,
            color: kblack,
          ),
        ),
        kheight12,
        Text(
          "Our app works seamlessly with smart devices to enhance your experience.",
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
            letterSpacing: -0.2,
            fontFamily: poppinsFont,
            color: Color(0xff999997),
          ),
          textAlign: TextAlign.center,
        ),
        Gap(32),
        PrimaryButton(
          title: "Stand on Scale",
          onTap: () {
            connectSdkController.checkBluetoothPermission().then((value) {
              if (value == true) {
                connectSdkController.connectWeightScale();
              }
            });
          },
        ),
      ],
    );
  }
}

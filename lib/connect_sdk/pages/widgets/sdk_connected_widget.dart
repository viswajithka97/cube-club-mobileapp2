import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../core/asset_images.dart';
import '../../../core/constants.dart';
import '../../../utils/common_widgets.dart';
import '../../controller/connect_sdk_controller.dart';
import '../list_full_weight_data.dart';
import 'weight_show_widget.dart';

class SDKConnectedWidget extends StatelessWidget {
  SDKConnectedWidget();
  final sdkController = Get.find<ConnectSDKController>();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Obx(() => Text(
              sdkController.is_checking.value
                  ? "Checking Weight"
                  : "Current Weight",
              style: TextStyle(
                color: kblack.withOpacity(0.3),
                fontWeight: FontWeight.w600,
                fontSize: 14,
                letterSpacing: -0.4,
              ),
            )),
        kheight4,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              KContainer(
                ontap: () {
                  sdkController.getFullTrackData();
                  Get.to(
                    () => CompleteWeightDataPage(),
                    transition: Transition.cupertino,
                  );
                },
                height: 48,
                width: 48,
                padding: EdgeInsets.all(10),
                borderRadius: BorderRadius.circular(12),
                color: kwhite.withOpacity(0.27),
                child: SvgPicture.asset(SDKAssets.sdk_analytics_icon),
              ),
              WeightCountWidget(),
              KContainer(
                ontap: () {
                  sdkController.connectWeightScale();
                },
                height: 48,
                width: 48,
                padding: EdgeInsets.all(10),
                borderRadius: BorderRadius.circular(12),
                color: kwhite.withOpacity(0.27),
                child: SvgPicture.asset(SDKAssets.sdk_refresh_icon),
              ),
            ],
          ),
        ),
        kheight10,
        Obx(
          () => sdkController.is_refreshed.value == true &&
                  sdkController.is_logged.value == false
              ? FittedBox(
                  child: KContainer(
                    ontap: () {
                      sdkController.createSdkTrack();
                    },
                    borderRadius: BorderRadius.circular(24),
                    color: kblack,
                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 30),
                    child: Center(
                      child: Text(
                        "Log Weight",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          letterSpacing: -0.4,
                          color: primaryColor,
                        ),
                      ),
                    ),
                  ),
                )
              : SizedBox(),
        ),
      ],
    );
  }
}

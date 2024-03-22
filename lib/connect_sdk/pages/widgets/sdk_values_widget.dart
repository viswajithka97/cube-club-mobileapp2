import 'package:Dopamine.fit/connect_sdk/controller/connect_sdk_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import 'sdk_row_tile_widget.dart';

class SdkValuesWidget extends StatelessWidget {
  const SdkValuesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: GetBuilder<ConnectSDKController>(
        id: "value",
        builder: (connectSdkController) {
          return Column(
            children: [
              Gap(Get.height / 2.2),
              SdkRowTileWidget(
                title1: "BMI",
                title2: "FAT(%)",
                title3: "BMR(Kcal/day)",
                value1: connectSdkController.weightData.value.bmi.toString(),
                value2: connectSdkController.weightData.value.bfr.toString(),
                value3: connectSdkController.weightData.value.bmr.toString(),
                stats1: "stats1",
                stats2: "stats2",
                stats3: "stats3",
              ),
              kheight16,
              SdkRowTileWidget(
                title1: "Water(%)",
                title2: "Body Age",
                title3: "Muscle(%)",
                value1: connectSdkController.weightData.value.vwc.toString(),
                value2: connectSdkController.weightData.value.physicalAge
                    .toString(),
                value3: connectSdkController.weightData.value.rom.toString(),
                stats1: "stats1",
                stats2: "stats2",
                stats3: "stats3",
              ),
              kheight16,
              SdkRowTileWidget(
                title1: "Obesity(%)",
                title2: "Visceral Fat(%)",
                title3: "Protein(%)",
                value1: connectSdkController.weightData.value.sfr.toString(),
                value2: connectSdkController.weightData.value.uvi.toString(),
                value3: connectSdkController.weightData.value.pp.toString(),
                stats1: "stats1",
                stats2: "stats2",
                stats3: "stats3",
              ),
              Gap(Get.height / 5)
            ],
          );
        },
      ),
    );
  }
}

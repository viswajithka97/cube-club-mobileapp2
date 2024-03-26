import 'package:Dopamine.fit/connect_sdk/controller/connect_sdk_controller.dart';
import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import 'calculate_data_metric.dart';
import 'sdk_row_tile_widget.dart';

class SdkValuesWidget extends StatelessWidget {
  SdkValuesWidget({super.key});

  final userController = Get.find<UserController>();
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: GetBuilder<ConnectSDKController>(
        id: "value",
        builder: (connectSdkController) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(Get.height / 2.2),
              Text(
                "Health Data",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                  letterSpacing: -0.2,
                  fontFamily: poppinsFont,
                  color: kblack,
                ),
              ),
              kheight20,
              SdkRowTileWidget(
                title1: "BMI",
                title2: "FAT(%)",
                title3: "BMR(Kcal/day)",
                value1: connectSdkController.weightData.value.bmi.toString(),
                value2: connectSdkController.weightData.value.bfr.toString(),
                value3: connectSdkController.weightData.value.bmr.toString(),
                stats1: categorizeBMI(
                    double.parse(connectSdkController.weightData.value.bmi!)),
                stats2: categorizeFat(
                    double.parse(connectSdkController.weightData.value.bfr!),
                    userController.user.value.gender == "male" ? 1 : 2),
                stats3: categorizeBMR(
                    double.parse(connectSdkController.weightData.value.bmr!)),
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
                stats1: categorizeVWC(
                    double.parse(connectSdkController.weightData.value.vwc!)),
                stats2: categorizeBodyAge(
                    int.parse(
                        connectSdkController.weightData.value.physicalAge!),
                    userController.user.value.age!),
                stats3: categorizeMuscleMass(
                    double.parse(connectSdkController.weightData.value.rom!)),
              ),
              kheight16,
              SdkRowTileWidget(
                title1: "Obesity(%)",
                title2: "Visceral Fat(%)",
                title3: "Protein(%)",
                value1: connectSdkController.weightData.value.sfr.toString(),
                value2: connectSdkController.weightData.value.uvi.toString(),
                value3: connectSdkController.weightData.value.pp.toString(),
                stats1: categorizeObesity(
                    double.parse(connectSdkController.weightData.value.sfr!)),
                stats2: categorizeVisceralFat(
                    int.parse(connectSdkController.weightData.value.uvi!)),
                stats3: categorizeProtein(
                    double.parse(connectSdkController.weightData.value.pp!)),
              ),
              Gap(Get.height / 5)
            ],
          );
        },
      ),
    );
  }
}

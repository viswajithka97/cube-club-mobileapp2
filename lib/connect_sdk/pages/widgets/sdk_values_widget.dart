import 'dart:io';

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
                  title2: "BFR",
                  title3: "BMR",
                  value1: Platform.isAndroid
                      ? connectSdkController
                          .weightDataAndroid.value.bodyFatData!.bmi
                          .toString()
                      : connectSdkController.weightDataios.value.bmi.toString(),
                  value2: Platform.isAndroid
                      ? connectSdkController
                          .weightDataAndroid.value.bodyFatData!.bfr
                          .toString()
                      : connectSdkController.weightDataios.value.bfr.toString(),
                  value3: Platform.isAndroid
                      ? connectSdkController
                          .weightDataAndroid.value.bodyFatData!.bmi
                          .toString()
                      : connectSdkController.weightDataios.value.bmi.toString(),
                  stats1: "stats1",
                  stats2: "stats2",
                  stats3: "stats3",
                ),
                kheight16,
                SdkRowTileWidget(
                  title1: "VWC",
                  title2: "Physical Age",
                  title3: "ROM",
                  value1: Platform.isAndroid
                      ? connectSdkController
                          .weightDataAndroid.value.bodyFatData!.vwc
                          .toString()
                      : connectSdkController.weightDataios.value.vwc.toString(),
                  value2: Platform.isAndroid
                      ? connectSdkController
                          .weightDataAndroid.value.bodyFatData!.bodyAge
                          .toString()
                      : connectSdkController.weightDataios.value.physicalAge
                          .toString(),
                  value3: Platform.isAndroid
                      ? connectSdkController
                          .weightDataAndroid.value.bodyFatData!.rom
                          .toString()
                      : connectSdkController.weightDataios.value.rom.toString(),
                  stats1: "stats1",
                  stats2: "stats2",
                  stats3: "stats3",
                ),
                kheight16,
                SdkRowTileWidget(
                  title1: "SFR",
                  title2: "UVI",
                  title3: "PP",
                  value1: Platform.isAndroid
                      ? connectSdkController
                          .weightDataAndroid.value.bodyFatData!.sfr
                          .toString()
                      : connectSdkController.weightDataios.value.sfr.toString(),
                  value2: Platform.isAndroid
                      ? connectSdkController
                          .weightDataAndroid.value.bodyFatData!.uvi
                          .toString()
                      : connectSdkController.weightDataios.value.uvi.toString(),
                  value3: Platform.isAndroid
                      ? connectSdkController
                          .weightDataAndroid.value.bodyFatData!.pp
                          .toString()
                      : connectSdkController.weightDataios.value.pp.toString(),
                  stats1: "stats1",
                  stats2: "stats2",
                  stats3: "stats3",
                ),
                Gap(Get.height / 5)
              ],
            );
          }),
    );
  }
}

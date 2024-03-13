// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/post_activity/controller/activity_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:numberpicker/numberpicker.dart';

import '../../../core/constants.dart';
import '../../../utils/common_widgets.dart';
import '../../models/activity_list_model.dart';
import '../../models/selected_activity_model.dart';

Future<dynamic> getTrackingTypeSheet(
    ActivityListModel model, BuildContext context,
    {bool isFromActivityDose = false}) {
  final activityController = Get.find<ActivityController>();
  return Get.bottomSheet(
    isDismissible: false,
    enableDrag: false,
    isScrollControlled: true,
    Container(
      // height: Get,
      width: Get.width,
      decoration: BoxDecoration(
        color: kwhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 26,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tracking type',
            style: TextStyle(
              color: Color(0xFF1A1F26),
              fontSize: 28,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.56,
            ),
          ),
          kheight30,
          Row(
            children: [
              Obx(() => Bounceable(
                    onTap: () {
                      if (activityController.trackingType.value == "Time") {
                        activityController.trackingType.value = "";
                      } else {
                        activityController.trackingType.value = "Time";
                      }

                      log(activityController.trackingType.value);
                    },
                    child: Container(
                      width: 22,
                      height: 22,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: activityController.trackingType.value == "Time"
                            ? kblack
                            : Colors.transparent,
                        border: Border.all(
                          color: kblack,
                        ),
                        borderRadius: BorderRadius.circular(
                          2,
                        ),
                      ),
                      child: activityController.trackingType.value == "Time"
                          ? Icon(
                              Icons.done,
                              color: kwhite,
                              size: 18,
                            )
                          : SizedBox(),
                    ),
                  )),
              kwidth10,
              Text(
                'Time',
                style: TextStyle(
                  color: Color(0xFF1A1F26),
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.48,
                ),
              )
            ],
          ),
          Align(
            alignment: Alignment.center,
            child: Text(
              'Hours',
              style: TextStyle(
                color: Color(0xFF6A7079),
                fontSize: 14,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.28,
              ),
            ),
          ),
          kheight5,
          Align(
            alignment: Alignment.center,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    activityController.decreaseActivityTime();
                  },
                  icon: SvgPicture.asset(
                    ActivityAssets.remove_icon,
                    color: kblack,
                  ),
                ),
                Obx(() {
                  return Text(
                    "${activityController.activityHourTime.value}:${activityController.activityMinuteTime.value == 0 ? "00" : activityController.activityMinuteTime.value}",
                    style: TextStyle(
                      color: kblack,
                      fontSize: 36,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.72,
                    ),
                  );
                }),
                IconButton(
                  onPressed: () {
                    activityController.increaseActivityTime();
                  },
                  icon: Icon(
                    Icons.add,
                    color: kblack,
                    size: 30,
                  ),
                ),
              ],
            ),
          ),
          // kheight5,
          kheight15,
          Align(
            alignment: Alignment.center,
            child: Text(
              "Or",
              style: TextStyle(
                color: Color(0xFFCBD1D9),
                fontSize: 25,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.28,
              ),
            ),
          ),
          // kheight15,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
                () => Bounceable(
                  onTap: () {
                    if (activityController.trackingType.value == "Sets") {
                      activityController.trackingType.value = "";
                    } else {
                      activityController.trackingType.value = "Sets";
                    }

                    log(activityController.trackingType.value);
                  },
                  child: Container(
                    width: 22,
                    height: 22,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: activityController.trackingType.value == "Sets"
                          ? kblack
                          : Colors.transparent,
                      border: Border.all(
                        color: kblack,
                      ),
                      borderRadius: BorderRadius.circular(
                        2,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: activityController.trackingType.value == "Sets"
                        ? Icon(
                            Icons.done,
                            color: kwhite,
                            size: 18,
                          )
                        : SizedBox(),
                  ),
                ),
              ),
              kwidth15,
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Reps',
                    style: TextStyle(
                      color: Color(0xFF1A1F26),
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.48,
                    ),
                  ),
                  kheight10,
                  Obx(() => NumberPicker(
                        itemWidth: 40,
                        axis: Axis.horizontal,
                        value: activityController.repsCount.value,
                        minValue: 1,
                        selectedTextStyle: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: kblack,
                        ),
                        haptics: true,
                        maxValue: 100,
                        onChanged: (value) {
                          activityController.repsCount.value = value;
                        },
                      )),
                  Row(
                    children: [
                      SvgPicture.asset(
                        ActivityAssets.step1,
                      ),
                      SizedBox(width: 24),
                      SvgPicture.asset(
                        ActivityAssets.step2,
                      ),
                      SizedBox(width: 24),
                      SvgPicture.asset(
                        ActivityAssets.step3,
                        color: kblack,
                      ),
                      SizedBox(width: 24),
                      SvgPicture.asset(
                        ActivityAssets.step4,
                      ),
                      SizedBox(width: 24),
                      SvgPicture.asset(
                        ActivityAssets.step5,
                      )
                    ],
                  )
                ],
              ),
              SizedBox(width: 60),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Sets',
                    style: TextStyle(
                      color: Color(0xFF1A1F26),
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.48,
                    ),
                  ),
                  kheight10,
                  Obx(() => NumberPicker(
                        itemWidth: 40,
                        selectedTextStyle: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: kblack,
                        ),
                        axis: Axis.horizontal,
                        value: activityController.setsCount.value,
                        minValue: 1,
                        haptics: true,
                        maxValue: 100,
                        onChanged: (value) {
                          activityController.setsCount.value = value;
                        },
                      )),
                  Row(
                    children: [
                      SvgPicture.asset(
                        "images/sets1.svg",
                      ),
                      SizedBox(width: 24),
                      SvgPicture.asset(
                        "images/sets2.svg",
                      ),
                      SizedBox(width: 24),
                      SvgPicture.asset(
                        "images/sets3.svg",
                        color: kblack,
                      ),
                      SizedBox(width: 24),
                      SvgPicture.asset(
                        "images/sets2.svg",
                      ),
                      SizedBox(width: 24),
                      SvgPicture.asset(
                        "images/sets1.svg",
                      )
                    ],
                  )
                ],
              ),
            ],
          ),
          kheight20,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                ActivityAssets.swipe_decrease,
              ),
              SvgPicture.asset(
                ActivityAssets.swipe_decrease,
              ),
              kwidth2,
              Text(
                'Swipe to increase',
                style: TextStyle(
                  color: Color(0xFFCBD1D9),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.28,
                ),
              ),
              kwidth2,
              SvgPicture.asset(
                ActivityAssets.swipe_increase,
              ),
              SvgPicture.asset(
                ActivityAssets.swipe_increase,
              )
            ],
          ),
          kheight20,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Bounceable(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    width: 156,
                    height: 60,
                    decoration: BoxDecoration(
                      color: kwhite,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Color(0xffD2D2D2),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: kblack,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Flexible(
                child: PrimaryButton(
                    title: "Done",
                    onTap: () {
                      if (activityController.trackingType.value == "") {
                        showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return WarningDialog(
                                description: 'Please select the tracking type',
                                btnTitle: 'Okay',
                                onTap: () {
                                  Get.back();
                                },
                              );
                            });
                      } else {
                        //Need_to_change
                        final newModel = SelectedActivityModel(
                          activityId: model.activityId,
                          activityName: model.activityName,
                          categoryId: model.subCatId,
                          categoryName: model.subCatName,
                          reps: activityController.repsCount.value,
                          selectedTime:
                              "${activityController.activityHourTime.value}:${activityController.activityMinuteTime.value}",
                          sets: activityController.setsCount.value,
                          timeFormat:
                              activityController.activityHourTime.value == "00"
                                  ? "Min"
                                  : "Hr",
                          trackingType: activityController.trackingType.value,
                        );
                        bool modelAlreadyExists = false;

                        for (var existingModel
                            in activityController.selectedActivityModelList) {
                          if (existingModel.activityId == newModel.activityId &&
                              existingModel.activityName ==
                                  newModel.activityName &&
                              existingModel.categoryId == newModel.categoryId &&
                              existingModel.categoryName ==
                                  newModel.categoryName &&
                              existingModel.reps == newModel.reps &&
                              existingModel.selectedTime ==
                                  newModel.selectedTime &&
                              existingModel.sets == newModel.sets &&
                              existingModel.timeFormat == newModel.timeFormat &&
                              existingModel.trackingType ==
                                  newModel.trackingType) {
                            modelAlreadyExists = true;
                            break;
                          }
                        }

                        if (!modelAlreadyExists) {
                          activityController.selectedActivityModelList
                              .add(newModel);
                        } else {
                          log("Model already exists");
                        }
                        activityController.update();
                        Get.back();
                      }
                    }),
              )
            ],
          ),
        ],
      ),
    ),
  );
}

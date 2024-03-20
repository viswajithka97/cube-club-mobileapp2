// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/post_activity/controller/activity_controller.dart';
import 'package:Dopamine.fit/post_activity/pages/post_activity_page.dart';
import 'package:Dopamine.fit/post_activity/pages/widgets/select_activity_category_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../../utils/button_delay.dart';
import '../../../utils/common_widgets.dart';
import '../workouts_list_page.dart';

void aiWorkoutPopup(BuildContext context, ActivityController controller) {
  showDialog(
    context: context,
    builder: (BuildContext context) => Dialog(
      // insetPadding: EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
      child: Container(
        // padding: EdgeInsets.all(8),
        width: Get.width,
        decoration: BoxDecoration(
          color: kwhite,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min, // To make the card compact
            children: [
              // GestureDetector(
              //   onTap: () {
              //     Get.back();
              //   },
              //   child: const Padding(
              //     padding: EdgeInsets.all(8.0),
              //     child: Align(
              //       alignment: Alignment.centerRight,
              //       child: Icon(Icons.close, color: kblack),
              //     ),
              //   ),
              // ),
              SvgPicture.asset(
                ActivityAssets.ai_workout_icon,
                height: 28,
                width: 28,
              ),
              kheight12,
              const Text(
                'Generate AI Workout',
                style: TextStyle(
                  color: Color(0xFF1B1B1B),
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.2,
                ),
              ),
              // kheight12,
              // const _ProductSelectWidget(),

              kheight16,

              GestureDetector(
                onTap: () {
                  selectCategorySheet(is_ai: true, is_selected: true);
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xffEDEFF1),
                    ),
                    borderRadius: kradius8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Obx(() => Text(
                            controller.selectedCategoryName.value == ""
                                ? "Select Category"
                                : controller.selectedCategoryName.value,
                            style: TextStyle(
                              color: controller.selectedCategoryName.value ==
                                      "Select Category"
                                  ? Color(0xffCCCCC9)
                                  : kblack,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          )),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: Color(0xff2B2B2B),
                      )
                    ],
                  ),
                ),
              ),
              kheight16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // beginer
                  _LevelWidget(
                    title: "Beginner",
                    controller: controller,
                    ontap: () {
                      controller.workOutlevel.value = "Beginner";
                      log(controller.workOutlevel.value.toString());
                    },
                  ),
                  // intermediate
                  _LevelWidget(
                    title: "Intermediate",
                    controller: controller,
                    ontap: () {
                      controller.workOutlevel.value = "Intermediate";
                      log(controller.workOutlevel.value.toString());
                    },
                  ),
                  // advanced
                  _LevelWidget(
                    title: "Advanced",
                    controller: controller,
                    ontap: () {
                      controller.workOutlevel.value = "Advanced";
                      log(controller.workOutlevel.value.toString());
                    },
                  ),
                ],
              ),

              kheight25,
              PrimaryButton(
                title: "Generate  Workout",
                onTap: () async {
                  if (controller.selectedCategoryId.value != 0) {
                    Get.back();
                    controller
                        .getAIWorkout(
                      catId: controller.selectedCategoryId.value,
                      catName: controller.selectedCategoryName.value,
                      level: controller.workOutlevel.value,
                      time: "10",
                      post_id: controller.post_id.value,
                    )
                        .then((value) {
                      if (controller.selectedActivityModelList.isEmpty) {
                        Get.to(() => PostActivityPage(
                              is_ai: true,
                            ));
                      } else {
                        Get.to(
                          () => WorkoutsListPage(),
                          transition: Transition.cupertino,
                        );
                      }
                    });
                  } else {
                    showDialog(
                      context: Get.context!,
                      builder: (BuildContext context) {
                        return WarningDialog(
                          description: 'Please select Category',
                          btnTitle: 'Okay',
                          onTap: () {
                            Get.back();
                          },
                        );
                      },
                    );
                  }
                },
              ),

              TextButton(
                  onPressed: () {
                    Get.back();
                    if (controller.post_id.value != 0) {
                      controller.disposePost(
                        feedback: "",
                        context: context,
                        isFromDispose: true,
                      );
                    }
                  },
                  style: const ButtonStyle(
                    enableFeedback: false,
                    splashFactory: NoSplash.splashFactory,
                  ),
                  child: const Text(
                    "Back",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      letterSpacing: -0.4,
                      fontFamily: "poppins",
                      color: kblack,
                    ),
                  ))
            ],
          ),
        ),
      ),
    ),
  );
}

class _ProductSelectWidget extends StatelessWidget {
  const _ProductSelectWidget();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        borderRadius: kradius8,
        border: Border.all(
          color: const Color(0xffEDEFF1),
        ),
      ),
      child: Wrap(
        runSpacing: 4,
        spacing: 2,
        crossAxisAlignment: WrapCrossAlignment.start,
        children: [
          ...List.generate(
            2,
            (index) => const Chip(
              backgroundColor: kwhite,
              side: BorderSide(color: Color(0xffCCCCC9)),
              label: Text(
                "Powerbells pro",
                style: TextStyle(
                  color: Color(0xff1A1919),
                ),
              ),
            ),
          ),
          Bounceable(
            onTap: () {
              buttonOntapDelayMethod(ontap: () {});
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(49),
                border: Border.all(
                  color: const Color(0xff94C1F6),
                ),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.add,
                    color: Color(0xff2988F6),
                  ),
                  Text(
                    "Add Equipment",
                    style: TextStyle(
                      color: Color(0xff2988F6),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      fontFamily: "poppins",
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _LevelWidget extends StatelessWidget {
  final String title;
  final VoidCallback ontap;
  final ActivityController controller;

  const _LevelWidget({
    required this.title,
    required this.controller,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() => GestureDetector(
          onTap: ontap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            // height: 43,
            decoration: BoxDecoration(
              color: controller.workOutlevel.value == title
                  ? const Color(0xffCCCCC9)
                  : Colors.transparent,
              border: Border.all(
                color: controller.workOutlevel.value == title
                    ? transparent
                    : const Color(0xffEDEFF1),
                width: 1,
              ),
              borderRadius: BorderRadius.circular(49),
            ),
            alignment: Alignment.center,
            child: Text(
              title,
              style: TextStyle(
                color: controller.workOutlevel.value == title
                    ? const Color(0xff1A1919)
                    : const Color(0xFF1A1F26),
                fontSize: 12,
                fontWeight: controller.workOutlevel.value == title
                    ? FontWeight.w500
                    : FontWeight.w400,
              ),
            ),
          ),
        ));
  }
}

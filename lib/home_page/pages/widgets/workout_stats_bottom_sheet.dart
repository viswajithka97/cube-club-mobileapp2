import 'dart:developer';

import 'package:Dopamine.fit/home_page/models/feed_model.dart';
import 'package:Dopamine.fit/root_page/controller/root_page_controller.dart';
import 'package:Dopamine.fit/root_page/pages/root_page.dart';
import 'package:Dopamine.fit/utils/button_delay.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../core/asset_images.dart';
import '../../../core/constants.dart';

workoutActivityBottomSheet(FeedDataModel model) {
  final scrollController = ScrollController();
  log(model.activityNames.toString());
  Get.bottomSheet(
    Container(
      height: _checkSkuCodeIsNull(model) ? Get.height / 3 : null,
      decoration: BoxDecoration(
        color: kwhite,
        borderRadius: kradius14,
      ),
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: EdgeInsets.all(16),
                height: 5,
                width: 100,
                decoration:
                    BoxDecoration(color: kblack, borderRadius: kradius12),
              ),
            ],
          ),
          kheight16,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "•  Routine Log",
                style: TextStyle(
                  color: Color(0xFF1A1F26),
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.72,
                ),
              ),
            ],
          ),
          kheight25,
          model.skuCode != null
              ? Bounceable(
                  onTap: () {
                    final rootPageController = Get.find<RootPageController>();
                    buttonOntapDelayMethod(
                      ontap: () {
                        rootPageController.bottomBarSelectedIndex.value = 2;
                        rootPageController.productUrl.value =
                            model.websiteReviewLink!;
                        rootPageController.update(["bottom_nav_bar"]);
                        Get.offAll(
                          () => RootPage(),
                        );
                      },
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Color(0xffF4C430),
                          Color(0xffFFDF00),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: EdgeInsets.only(bottom: 16),
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Container(
                                height: 67,
                                width: 67,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: kwhite,
                                ),
                                child: Image.network(
                                  model.imgUrl!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            kwidth12,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "with Workout gear",
                                  style: TextStyle(
                                    color: kblack.withOpacity(0.4),
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                    letterSpacing: -0.2,
                                    fontFamily: poppinsFont,
                                  ),
                                ),
                                Gap(9),
                                SizedBox(
                                  width: Get.width / 1.7,
                                  child: Text(
                                    model.productName!,
                                    style: TextStyle(
                                      color: kblack,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 16,
                                      letterSpacing: -0.4,
                                      fontFamily: poppinsFont,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Icon(
                          Icons.chevron_right_outlined,
                        )
                      ],
                    ),
                  ),
                )
              : SizedBox(),
          Expanded(
            child: Container(
              height: Get.height,
              child: Scrollbar(
                interactive: true,
                controller: scrollController,
                child: ListView.separated(
                    // shrinkWrap: true,
                    controller: scrollController,
                    itemBuilder: (context, index) {
                      return Row(
                        children: [
                          Container(
                            height: 36,
                            width: 36,
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Color(0xffF1F1F0),
                              borderRadius: kradius4,
                            ),
                            child: SvgPicture.asset(
                              ActivityAssets.routine_log_icon,
                            ),
                          ),
                          kwidth12,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: Get.width / 1.3,
                                child: Text(
                                  model.activityNames![index],
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: poppinsFont,
                                    letterSpacing: -0.4,
                                  ),
                                ),
                              ),
                              model.activityDetails![index].trackingType ==
                                      "Time"
                                  ? Row(
                                      children: [
                                        Text(
                                          returnTime(
                                            model.activityDetails![index]
                                                    .duraton ??
                                                "",
                                          ),
                                          style: const TextStyle(
                                            color: Color(0x7F1A1F26),
                                            fontSize: 12,
                                            fontFamily: poppinsFont,
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: -0.4,
                                          ),
                                        ),
                                        kwidth10,
                                        Text(
                                          model.activityDetails![index]
                                                      .timeFormat ==
                                                  "Hr"
                                              ? "Hour"
                                              : 'Minutes',
                                          style: const TextStyle(
                                            color: Color(0x7F1A1F26),
                                            fontSize: 12,
                                            fontFamily: poppinsFont,
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: -0.21,
                                          ),
                                        ),
                                      ],
                                    )
                                  : Row(
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              model.activityDetails![index].sets
                                                  .toString(),
                                              style: TextStyle(
                                                color: Color(0x7F1A1F26),
                                                fontSize: 12,
                                                fontFamily: poppinsFont,
                                                fontWeight: FontWeight.w500,
                                                letterSpacing: -0.4,
                                              ),
                                            ),
                                            Text(
                                              ' Sets',
                                              style: TextStyle(
                                                color: Color(0x7F1A1F26),
                                                fontSize: 12,
                                                fontFamily: poppinsFont,
                                                fontWeight: FontWeight.w500,
                                                letterSpacing: -0.4,
                                              ),
                                            ),
                                          ],
                                        ),
                                        kwidth10,
                                        Row(
                                          children: [
                                            Text(
                                              model.activityDetails![index].reps
                                                  .toString(),
                                              style: TextStyle(
                                                color: Color(0x7F1A1F26),
                                                fontSize: 12,
                                                fontFamily: poppinsFont,
                                                fontWeight: FontWeight.w500,
                                                letterSpacing: -0.4,
                                              ),
                                            ),
                                            Text(
                                              ' Reps',
                                              style: TextStyle(
                                                color: Color(0x7F1A1F26),
                                                fontSize: 12,
                                                fontFamily: poppinsFont,
                                                fontWeight: FontWeight.w500,
                                                letterSpacing: -0.4,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    )
                            ],
                          )
                        ],
                      );
                    },
                    separatorBuilder: (context, index) => kheight15,
                    itemCount: model.activityNames!.length),
              ),
            ),
          ),
          kheight30,
        ],
      ),
    ),
  );
}

bool _checkSkuCodeIsNull(FeedDataModel model) {
  final result = model.activityNames == null || model.activityNames!.isEmpty;
  final isSKUnull = model.skuCode == null || model.skuCode!.isEmpty;
  log("result ${result != isSKUnull}");

  if (result == true && isSKUnull == false) {
    return true;
  } else {
    return false;
  }
}

String returnTime(String timeString) {
  if (timeString.length > 1) {
    List<String> parts = timeString.split(':');
    int hours = int.parse(parts[0]);
    int minutes = int.parse(parts[1]);

    if (hours == 0) {
      return minutes.toString();
    } else {
      return timeString;
    }
  } else {
    return timeString;
  }
}

import 'package:Dopamine.fit/home_page/models/feed_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../core/asset_images.dart';
import '../../../core/constants.dart';

void workoutActivityBottomSheet(FeedDataModel model) {
  final scrollController = ScrollController();
  Get.bottomSheet(Container(
    decoration: BoxDecoration(
      color: kwhite,
      borderRadius: kradius14,
    ),
    padding: EdgeInsets.symmetric(horizontal: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: EdgeInsets.all(16),
              height: 5,
              width: 100,
              decoration: BoxDecoration(color: kblack, borderRadius: kradius12),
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
        Container(
          child: Scrollbar(
            interactive: true,
            controller: scrollController,
            child: ListView.separated(
                shrinkWrap: true,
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
                          model.activityDetails![index].trackingType == "Time"
                              ? Row(
                                  children: [
                                    Text(
                                      returnTime(
                                        model.activityDetails![index].duraton ??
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
        Spacer(),
        kheight30,
      ],
    ),
  ));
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

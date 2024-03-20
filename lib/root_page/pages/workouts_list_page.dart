import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/post_activity/controller/activity_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../core/constants.dart';
import '../../post_activity/pages/post_activity_page.dart';
import '../../utils/common_widgets.dart';

class WorkoutsListPage extends StatelessWidget {
  final activityController = Get.find<ActivityController>();
  WorkoutsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor1,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "AI Workout Plan",
              style: Theme.of(context).textTheme.displayLarge,
            ),
            Text(
              "Personalised plan",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .copyWith(color: const Color(0xffabb2bc)),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              kheight14,
              Container(
                decoration: BoxDecoration(
                  color: kwhite,
                  borderRadius: kradius6,
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                child: Text(
                  activityController.selectedCategoryName.value,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              kheight10,
              GetBuilder<ActivityController>(
                builder: (context) {
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final model =
                          activityController.selectedActivityModelList[index];
                      return Container(
                        padding: const EdgeInsets.only(
                            top: 16, left: 16, right: 8, bottom: 16),
                        decoration: BoxDecoration(
                          color: kwhite,
                          borderRadius: kradius8,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                SvgPicture.asset(
                                  ActivityAssets.log_icon,
                                ),
                                kwidth16,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: Get.width / 1.9,
                                      child: Text(
                                        model.activityName,
                                        style: TextStyle(
                                          color: Color(0xFF1A1F26),
                                          fontSize: 16,
                                          fontFamily: 'Outfit',
                                          fontWeight: FontWeight.w500,
                                          letterSpacing: -0.24,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    kheight8,
                                    model.trackingType == "Time"
                                        ? Row(
                                            children: [
                                              const Text(
                                                // workoutController.returnTime(
                                                //   model.selectedTime.toString(),
                                                // ),
                                                "",
                                                style: TextStyle(
                                                  color: Color(0x7F1A1F26),
                                                  fontSize: 14,
                                                  fontFamily: 'Outfit',
                                                  fontWeight: FontWeight.w500,
                                                  letterSpacing: -0.21,
                                                ),
                                              ),
                                              kwidth3,
                                              Text(
                                                model.timeFormat == "Hr"
                                                    ? "Hour"
                                                    : 'Minutes',
                                                style: const TextStyle(
                                                  color: Color(0x7F1A1F26),
                                                  fontSize: 14,
                                                  fontFamily: 'Outfit',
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
                                                    model.sets.toString(),
                                                    style: TextStyle(
                                                      color: Color(0x7F1A1F26),
                                                      fontSize: 14,
                                                      fontFamily: 'Outfit',
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      letterSpacing: -0.21,
                                                    ),
                                                  ),
                                                  Text(
                                                    ' Sets',
                                                    style: TextStyle(
                                                      color: Color(0x7F1A1F26),
                                                      fontSize: 14,
                                                      fontFamily: 'Outfit',
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      letterSpacing: -0.21,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              kwidth10,
                                              Row(
                                                children: [
                                                  Text(
                                                    model.reps.toString(),
                                                    style: TextStyle(
                                                      color: Color(0x7F1A1F26),
                                                      fontSize: 14,
                                                      fontFamily: 'Outfit',
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      letterSpacing: -0.21,
                                                    ),
                                                  ),
                                                  Text(
                                                    ' Reps',
                                                    style: TextStyle(
                                                      color: Color(0x7F1A1F26),
                                                      fontSize: 14,
                                                      fontFamily: 'Outfit',
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      letterSpacing: -0.21,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          )
                                  ],
                                )
                              ],
                            ),
                            IconButton(
                              onPressed: () {
                                activityController.selectedActivityModelList
                                    .removeAt(index);
                                activityController.update();
                              },
                              icon: Icon(
                                Icons.close,
                                color: const Color(0xff1A1F26).withOpacity(0.4),
                              ),
                            )
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => kheight8,
                    itemCount:
                        activityController.selectedActivityModelList.length,
                  );
                },
              ),
              kheight30,
            ],
          ),
        ),
      ),
      bottomNavigationBar: KContainer(
        color: kwhite,
        padding:
            const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 40),
        child: PrimaryButton(
          title: "Post Activity",
          onTap: () {
            Get.off(
              () => const PostActivityPage(is_ai: true),
              transition: Transition.cupertino,
            );
          },
        ),
      ),
    );
  }
}

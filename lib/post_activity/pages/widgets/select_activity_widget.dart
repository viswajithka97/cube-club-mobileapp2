import 'package:Dopamine.fit/post_activity/controller/activity_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../core/asset_images.dart';
import '../../../core/constants.dart';
import '../../../utils/common_widgets.dart';
import 'select_tracking_type_widget.dart';

Future<dynamic> selectActivityWidget(
  List<TextEditingController> mealTextControllers,
  List<TextEditingController> portionTextControllers, {
  bool isFromActivityDose = false,
  bool isFromLogPage = false,
}) {
  final activityController = Get.find<ActivityController>();
  return Get.bottomSheet(
    isScrollControlled: true,
    enableDrag: false,
    Container(
      decoration: BoxDecoration(
        color: Color(0xFFF7F7F7),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      height: Get.height / 1.15,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 16),
            child: Text(
              'Workout Library',
              style: TextStyle(
                color: Color(0xFF1A1F26),
                fontSize: 28,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.56,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 17,
              vertical: 20,
            ),
            child: Container(
              margin: EdgeInsets.only(right: 15),
              height: 53,
              decoration: BoxDecoration(
                color: Color(0xFFF4F4F4),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Color(0xFFC9C9C9),
                ),
              ),
              child: TextFormField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 24),
                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: SvgPicture.asset(
                      ActivityAssets.search_icon,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                  hintText: "Search Activities",
                  hintStyle: TextStyle(
                    color: Color(0xFFC9C9C9),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                onChanged: (val) {
                  activityController.searchActivityListModel =
                      activityController.activityListModel.where(
                    (u) {
                      return u.activityName.toLowerCase().contains(val);
                    },
                  ).toList();
                  activityController.update();
                },
              ),
            ),
          ),

          // kheight25,
          Container(
            // color: Colors.amber,
            // alignment: Alignment.center,
            height: 45,
            child: ListView.separated(
              separatorBuilder: (context, index) => kwidth10,
              padding: EdgeInsets.only(left: 16, bottom: 8, right: 8, top: 8),
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: activityController.subCatModel.length,
              itemBuilder: (context, index) {
                final model = activityController.subCatModel[index];
                return GetBuilder<ActivityController>(
                    id: "activities",
                    builder: (controller) {
                      return Bounceable(
                        onTap: () {
                          print("object" + model.subCatId.toString());
                          if (activityController.filteredSubCatIdList
                              .contains(model.subCatId)) {
                            print("true");
                            activityController.filteredSubCatIdList
                                .remove(model.subCatId);
                            activityController.getActivityList(
                                // category_id:
                                //     activityController.selectedCategoryId.value,
                                );
                            activityController.update();
                          } else {
                            print("false");
                            activityController.filteredSubCatIdList
                                .add(model.subCatId);
                            activityController.filterActivityList(
                              category_id:
                                  activityController.selectedCategoryId.value,
                            );
                            activityController.update();
                          }
                        },
                        child: Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                          decoration: BoxDecoration(
                            color: activityController.filteredSubCatIdList
                                    .contains(model.subCatId)
                                ? primaryColor
                                : Color(0xffCACACA),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            model.subCatName,
                            style: TextStyle(
                              color: activityController.filteredSubCatIdList
                                      .contains(model.subCatId)
                                  ? kwhite
                                  : primaryBGBlack,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      );
                    });
              },
            ),
          ),
          kheight20,
          Expanded(
            flex: 6,
            child: GetBuilder<ActivityController>(
                id: "activities",
                builder: (controller) {
                  return ListView.builder(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    itemCount:
                        activityController.searchActivityListModel.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final model =
                          activityController.searchActivityListModel[index];
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: 200,
                                  child: Text(
                                    model.activityName,
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: kblack,
                                      fontWeight: FontWeight.w400,
                                      letterSpacing: -0.36,
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () async {
                                    activityController.repsCount = 10.obs;
                                    activityController.setsCount = 3.obs;
                                    activityController.trackingType.value = "";
                                    // if (activityController
                                    //         .selectedCategoryId.value ==
                                    //     "Nutrition") {
                                    //   activityController.trackingType.value =
                                    //       "nutrition";
                                    //   activityController.mealCount.value = 1;

                                    //   //Create_workout
                                    //   // await activityController.startWorkOut(
                                    //   //     categoryName: activityController
                                    //   //         .selectedCategory.value);
                                    //   // print("workout_id" +
                                    //   //     activityController
                                    //   //         .individualWorkOutId.value
                                    //   //         .toString());
                                    //   getNutritionSheet(
                                    //     model,
                                    //     context,
                                    //     mealTextControllers,
                                    //     portionTextControllers,
                                    //   );
                                    // } else {
                                    getTrackingTypeSheet(model, context,
                                        isFromActivityDose: isFromActivityDose);
                                    // }
                                  },
                                  child:
                                      activityController.checkIsActivityAdded(
                                                  model.activityId) ==
                                              true
                                          ? Container(
                                              width: 25,
                                              height: 25,
                                              alignment: Alignment.center,
                                              padding: EdgeInsets.all(3),
                                              decoration: BoxDecoration(
                                                color: primaryColor,
                                              ),
                                              child: Icon(
                                                Icons.done,
                                                color: kwhite,
                                                size: 18,
                                              ),
                                            )
                                          : Container(
                                              alignment: Alignment.center,
                                              width: 25,
                                              height: 25,
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  width: 2,
                                                  color: primaryColor,
                                                ),
                                              ),
                                              child: Icon(
                                                Icons.add,
                                                size: 20,
                                                color: primaryColor,
                                              ),
                                            ),
                                ),
                              ],
                            ),
                          ),
                          Divider(),
                        ],
                      );
                    },
                  );
                }),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: PrimaryButton(
                  title: "Add",
                  onTap: () async {
                    // activityController.lastWorkoutIndex.value =
                    //     activityController.selectedActivityModelList.length - 1;
                    // activityController.activityType.value = "";
                    Get.back();
                  }),
            ),
          ),
          kheight10,
        ],
      ),
    ),
  );
}

// ignore_for_file: deprecated_member_use

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/post_activity/controller/activity_controller.dart';
import 'package:Dopamine.fit/post_activity/pages/widgets/select_activity_category_widget.dart';
import 'package:Dopamine.fit/post_activity/pages/widgets/select_activity_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../controllers/user_controller.dart';
import '../../core/constants.dart';
import '../../utils/common_widgets.dart';
import 'camera_video_page.dart';
import 'widgets/video_player.dart';

class PostActivityPage extends StatefulWidget {
  final bool isWorkout;
  final bool isFromSyncData;
  final String trackingType;

  const PostActivityPage({
    super.key,
    this.isWorkout = false,
    this.isFromSyncData = false,
    this.trackingType = "",
  });

  @override
  State<PostActivityPage> createState() => _PostActivityPageState();
}

class _PostActivityPageState extends State<PostActivityPage> {
  TextEditingController textController = TextEditingController();
  final _editformKey = GlobalKey<FormState>();

  final activityController = Get.isRegistered<ActivityController>()
      ? Get.find<ActivityController>()
      : Get.put(ActivityController());
  final int proofCount = 0;
  // int workOutId = 0;

  @override
  void initState() {
    super.initState();
    activityController.getCategory();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kwhite,
        actions: [
          Bounceable(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 27),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: const Color(0xff222222),
              ),
              alignment: Alignment.center,
              child: const Text(
                "Post",
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xffFFDF00),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ).paddingOnly(
              right: 20,
              top: 10,
              bottom: 10,
            ),
          ),
        ],
        title: const Text(
          "Daily Dose",
          style: TextStyle(
            fontSize: 20,
            color: kblack,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _editformKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                kheight12,
                GetBuilder<UserController>(
                  builder: (controller) {
                    return Container(
                      padding: const EdgeInsets.only(
                        top: 16,
                        bottom: 16,
                        left: 16,
                        right: 16,
                      ),
                      width: Get.width,
                      decoration: const BoxDecoration(
                        color: kwhite,
                      ),
                      child: activityController.proofsClicked.isNotEmpty
                          ? SizedBox(
                              height: Get.height / 3,
                              child: Stack(
                                children: [
                                  PageView.builder(
                                    itemCount:
                                        activityController.proofsClicked.length,
                                    onPageChanged: (value) {
                                      // workoutController.proofIndex.value =
                                      //     value;
                                      // workoutController.update();
                                    },
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder: (context, index) {
                                      final model = activityController
                                          .proofsClicked[index];
                                      return model.type == "video"
                                          ? VideoPreviewWidget(
                                              videoUrl: model.path,
                                              isPortrait: true,
                                            )
                                          : CachedNetworkImage(
                                              placeholder: (context, url) =>
                                                  const Center(
                                                child: CircularProgressIndicator
                                                    .adaptive(),
                                              ),
                                              errorWidget:
                                                  (context, url, error) =>
                                                      const Icon(Icons.error),
                                              imageUrl: model.path,
                                              imageBuilder:
                                                  (context, imageProvider) {
                                                return Container(
                                                  width: Get.width,
                                                  height: 300,
                                                  decoration: BoxDecoration(
                                                      image: DecorationImage(
                                                        image: NetworkImage(
                                                          model.path,
                                                        ),
                                                        fit: BoxFit.cover,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10)),
                                                );
                                              },
                                            );
                                    },
                                  ),
                                  Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        GestureDetector(
                                          onTap: () {},
                                          child: Container(
                                            margin: const EdgeInsets.only(
                                                left: 8, bottom: 10),
                                            width: 38,
                                            height: 38,
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: const Color(0x991C1C1C)
                                                  .withOpacity(0.30),
                                            ),
                                            child: SvgPicture.asset(
                                              ActivityAssets.trashIcon,
                                            ),
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () async {
                                            _showProofPickupOptions();
                                          },
                                          child: Container(
                                            width: 38,
                                            height: 38,
                                            margin: const EdgeInsets.only(
                                              right: 8,
                                              bottom: 10,
                                            ),
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: const Color(0x991C1C1C)
                                                  .withOpacity(0.30),
                                            ),
                                            child: SvgPicture.asset(
                                              ActivityAssets.activityCameraIcon,
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Column(
                              children: [
                                GestureDetector(
                                  onTap: () async {
                                    _showProofPickupOptions();
                                  },
                                  child: DottedBorder(
                                    dashPattern: const [6, 6],
                                    color: const Color(0xffF1F1F0),
                                    strokeWidth: 2,
                                    radius: const Radius.circular(8),
                                    child: Container(
                                      width: 327,
                                      height: 100,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            ActivityAssets.dose_placeHolder,
                                            height: 24,
                                          ),
                                          const Text(
                                            "Add Images or Videos",
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              color: Color(0xff2b2b4d),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    );
                  },
                ),
                // GetBuilder<UserController>(builder: (co) {
                //   return
                //   workoutController.overallProofModelList.length > 1
                //       ? Container(
                //           color: kwhite,
                //           child: Center(
                //             child: AnimatedSmoothIndicator(
                //               activeIndex: workoutController.proofIndex.value,
                //               count: workoutController
                //                   .overallProofModelList.length,
                //               effect: ScrollingDotsEffect(
                //                 maxVisibleDots: 5,
                //                 activeDotColor: kblack.withOpacity(0.7),
                //                 dotColor: kblack.withOpacity(0.2),
                //                 dotHeight: 5,
                //                 dotWidth: 5,
                //                 spacing: 5,
                //               ),
                //               onDotClicked: (index) {},
                //             ),
                //           ),
                //         )
                //       : const SizedBox();
                // }),
                Container(
                  color: kwhite,
                  child: NewInputBoxWdiget(
                    controller: textController,
                    bgColor: kwhite,
                    hint: "Write a Caption ...",
                    title: '',
                    type: InputType.text,
                    initialValue: '',
                    isRequired: true,
                    onSaved: (v) {
                      print(v);
                    },
                    onChanged: (v) {},
                  ),
                ),
                kheight12,

                kheight12,
                Container(
                  width: Get.width,
                  height: 60,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: kwhite,
                  ),
                  alignment: Alignment.centerLeft,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "• Log Routine",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Bounceable(
                        onTap: () {
                          if (activityController.selectedCategoryId.value ==
                              0) {
                            selectCategorySheet();
                          } else {
                            selectActivityWidget([], []);
                          }
                        },
                        child: Container(
                          width: 20,
                          height: 20.333333492279053,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            color: const Color(0xff1114040f),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(Icons.add, size: 19),
                        ),
                      )
                    ],
                  ),
                ),
                GetBuilder<ActivityController>(
                    id: "activities",
                    builder: (controller) {
                      return controller.selectedActivityModelList.isEmpty
                          ? SizedBox()
                          : ListView.separated(
                              physics: const NeverScrollableScrollPhysics(),
                              separatorBuilder: (context, index) => kheight8,
                              shrinkWrap: true,
                              itemCount:
                                  controller.selectedActivityModelList.length,
                              itemBuilder: (context, index) {
                                final model = activityController
                                    .selectedActivityModelList[index];
                                return Container(
                                  padding: const EdgeInsets.all(16),
                                  // margin: const EdgeInsets.symmetric(horizontal: 16),
                                  decoration: BoxDecoration(
                                    color: kwhite,
                                    borderRadius: kradius8,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          SvgPicture.asset(
                                            ActivityAssets.log_icon,
                                          ),
                                          kwidth16,
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                width: Get.width / 1.9,
                                                child: const Text(
                                                  "Bench Press",
                                                  style: TextStyle(
                                                    color: Color(0xFF1A1F26),
                                                    fontSize: 16,
                                                    fontFamily: 'Outfit',
                                                    fontWeight: FontWeight.w500,
                                                    letterSpacing: -0.24,
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                              kheight8,
                                              model.trackingType == "Time"
                                                  ? Row(
                                                      children: [
                                                        Text(
                                                          model.timeFormat ==
                                                                  "Hr"
                                                              ? "Hour"
                                                              : 'Minutes',
                                                          style:
                                                              const TextStyle(
                                                            color: Color(
                                                                0x7F1A1F26),
                                                            fontSize: 14,
                                                            fontFamily:
                                                                'Outfit',
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            letterSpacing:
                                                                -0.21,
                                                          ),
                                                        ),
                                                        Text(
                                                          activityController
                                                              .returnTime(
                                                            model.selectedTime
                                                                .toString(),
                                                          ),
                                                          style:
                                                              const TextStyle(
                                                            color: Color(
                                                                0x7F1A1F26),
                                                            fontSize: 14,
                                                            fontFamily:
                                                                'Outfit',
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            letterSpacing:
                                                                -0.21,
                                                          ),
                                                        )
                                                      ],
                                                    )

                                                  //     Text(
                                                  //       model.mealCount
                                                  //           .toString(),
                                                  //       style: const TextStyle(
                                                  //         color:
                                                  //             Color(0x7F1A1F26),
                                                  //         fontSize: 14,
                                                  //         fontFamily: 'Outfit',
                                                  //         fontWeight:
                                                  //             FontWeight.w500,
                                                  //         letterSpacing: -0.21,
                                                  //       ),
                                                  //     )
                                                  //   ],
                                                  // )
                                                  : const Row(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Text(
                                                              "10",
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0x7F1A1F26),
                                                                fontSize: 14,
                                                                fontFamily:
                                                                    'Outfit',
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                letterSpacing:
                                                                    -0.21,
                                                              ),
                                                            ),
                                                            Text(
                                                              ' Sets',
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0x7F1A1F26),
                                                                fontSize: 14,
                                                                fontFamily:
                                                                    'Outfit',
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                letterSpacing:
                                                                    -0.21,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        kwidth10,
                                                        Row(
                                                          children: [
                                                            Text(
                                                              "10",
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0x7F1A1F26),
                                                                fontSize: 14,
                                                                fontFamily:
                                                                    'Outfit',
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                letterSpacing:
                                                                    -0.21,
                                                              ),
                                                            ),
                                                            Text(
                                                              ' Reps',
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0x7F1A1F26),
                                                                fontSize: 14,
                                                                fontFamily:
                                                                    'Outfit',
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                letterSpacing:
                                                                    -0.21,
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
                                        onPressed: () {},
                                        icon: const Icon(
                                          Icons.close,
                                        ),
                                      )
                                    ],
                                  ),
                                );
                              },
                            );
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<dynamic> _showProofPickupOptions() {
    return Get.bottomSheet(
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: const BoxDecoration(
          color: kwhite,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        height: Get.height / 4.5,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center,
              child: Container(
                  width: 38,
                  height: 4,
                  decoration: ShapeDecoration(
                    color: const Color(0xFFE2E2E2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    ),
                  )),
            ),
            kheight16,
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                Get.to(
                  () => const CameraVideoPage(
                    isFromActivityDose: true,
                  ),
                  transition: Transition.cupertino,
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: kblack),
                  borderRadius: kradius8,
                ),
                height: 50,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(UploadAssets.cameraIcon),
                    kwidth4,
                    const Text(
                      "Camera",
                      style: TextStyle(
                        color: kblack,
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            kheight16,
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: kblack),
                  borderRadius: kradius8,
                ),
                height: 50,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(UploadAssets.gallery_icon),
                    kwidth4,
                    const Text(
                      "Gallery",
                      style: TextStyle(
                        color: kblack,
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

String convert24HourTo12HourFormat(String time24Hour) {
  // Parse the input time string
  DateTime dateTime = DateFormat('HH:mm:ss').parse(time24Hour);

  // Format the DateTime object to 12-hour time format
  String time12Hour = DateFormat('hh:mm a').format(dateTime);

  return time12Hour;
}
//   Future<dynamic> _selectCategorySheet() {
//     return Get.bottomSheet(
//       isScrollControlled: true,
//       Container(
//         decoration: const BoxDecoration(
//           color: Color(0xFFF7F7F7),
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(20),
//             topRight: Radius.circular(20),
//           ),
//         ),
//         height: Get.height / 1.15,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Padding(
//               padding: EdgeInsets.only(left: 16, top: 16),
//               child: Text(
//                 'Select Category',
//                 style: TextStyle(
//                   color: Color(0xFF1A1F26),
//                   fontSize: 28,
//                   fontWeight: FontWeight.w600,
//                   letterSpacing: -0.56,
//                 ),
//               ),
//             ),
//             kheight20,
//             GetBuilder<ExploreCategoryController>(builder: (controller) {
//               return Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 17,
//                   vertical: 20,
//                 ),
//                 child: Container(
//                   margin: const EdgeInsets.only(right: 15),
//                   height: 53,
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFF4F4F4),
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(
//                       color: const Color(0xFFC9C9C9),
//                     ),
//                   ),
//                   child: TextFormField(
//                     decoration: InputDecoration(
//                       contentPadding:
//                           const EdgeInsets.symmetric(horizontal: 24),
//                       suffixIcon: Padding(
//                         padding: const EdgeInsets.all(15.0),
//                         child: SvgPicture.asset(
//                           "images/search-normal.svg",
//                         ),
//                       ),
//                       border: const OutlineInputBorder(
//                         borderSide: BorderSide.none,
//                       ),
//                       hintText: "Search Workouts",
//                       hintStyle: const TextStyle(
//                         color: Color(0xFFC9C9C9),
//                         fontSize: 16,
//                         fontWeight: FontWeight.w400,
//                       ),
//                     ),
//                     onChanged: (val) {
//                       exploreCategoryController.searchCategoryListModel =
//                           exploreCategoryController.newCategoryListModel.where(
//                         (u) {
//                           return u.catName.toLowerCase().contains(val);
//                         },
//                       ).toList();
//                       exploreCategoryController.update();
//                     },
//                   ),
//                 ),
//               );
//             }),
//             Expanded(
//               child: GetBuilder<ExploreCategoryController>(
//                 builder: (controller) {
//                   return controller.newCategoryListModel.isEmpty
//                       ? const Center(
//                           child: CircularProgressIndicator.adaptive(),
//                         )
//                       : ListView.builder(
//                           keyboardDismissBehavior:
//                               ScrollViewKeyboardDismissBehavior.onDrag,
//                           itemCount: controller.searchCategoryListModel.length,
//                           shrinkWrap: true,
//                           itemBuilder: (context, index) {
//                             final model =
//                                 controller.searchCategoryListModel[index];
//                             return GestureDetector(
//                               onTap: () async {
//                                 await workoutController.startWorkOut(
//                                   categoryName: model.catName,
//                                   workout_type: widget.isWorkout == false
//                                       ? "non-workout"
//                                       : "workout",
//                                 );
//                                 print(
//                                     "workout_id${workoutController.individualWorkOutId.value}");
//                                 workoutController.getActivityList(
//                                     category_id: model.catId);
//                                 workoutController.getSubCategoryData(
//                                     category_id: model.catId);
//                                 workoutController.selectedCategory.value =
//                                     model.catName;
//                                 workoutController.selectedCategoryId.value =
//                                     model.catId;
//                                 workoutController.update();
//                                 controller.update();
//                                 Get.back();
//                               },
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Padding(
//                                     padding: const EdgeInsets.symmetric(
//                                       horizontal: 20,
//                                       vertical: 12,
//                                     ),
//                                     child: Row(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.center,
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         SizedBox(
//                                           width: 300,
//                                           child: Text(
//                                             "• ${model.catName}",
//                                             style: const TextStyle(
//                                               fontSize: 18,
//                                               fontWeight: FontWeight.w400,
//                                               letterSpacing: -0.36,
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   const Divider(),
//                                 ],
//                               ),
//                             );
//                           },
//                         );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

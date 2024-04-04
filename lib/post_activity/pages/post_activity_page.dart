// ignore_for_file: deprecated_member_use

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/post_activity/controller/activity_controller.dart';
import 'package:Dopamine.fit/post_activity/pages/widgets/select_activity_widget.dart';
import 'package:Dopamine.fit/post_activity/pages/widgets/select_category_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../core/constants.dart';
import '../../utils/common_widgets.dart';
import 'camera_video_page.dart';
import 'widgets/video_player.dart';

class PostActivityPage extends StatefulWidget {
  const PostActivityPage({
    super.key,
    this.is_ai = false,
  });

  final bool is_ai;

  @override
  State<PostActivityPage> createState() => _PostActivityPageState();
}

class _PostActivityPageState extends State<PostActivityPage> {
  final activityController = Get.isRegistered<ActivityController>()
      ? Get.find<ActivityController>()
      : Get.put(ActivityController());

  final int proofCount = 0;
  TextEditingController textController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool isPostDispose = false;

  @override
  void dispose() {
    super.dispose();
    if (isPostDispose == false) {
      activityController.disposePost(
        feedback: textController.text,
        context: context,
        isFromDispose: true,
      );
    }

    Get.delete<ActivityController>(force: true);
  }

  @override
  void initState() {
    isPostDispose = false;
    activityController.isSharePostClicked.value = false;
    super.initState();

    if (widget.is_ai == false) {
      activityController.getCategory();

      SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
        selectCategorySheet();
      });
    }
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
                activityController.pickWorkoutProof(context);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor1,
      appBar: AppBar(
        backgroundColor: kwhite,
        actions: [
          Bounceable(
            onTap: () {
              isPostDispose = true;
              if (activityController.isSharePostClicked.value == false) {
                if (_formKey.currentState!.validate()) {
                  activityController.sharePost(
                    feedback: textController.text,
                    context: context,
                  );
                }
              }
            },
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
          "Activity Post",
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
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                kheight12,
                GetBuilder<ActivityController>(
                  id: "proof",
                  builder: (controller) {
                    return Container(
                      padding: const EdgeInsets.only(
                        top: 16,
                        bottom: 16,
                        left: 16,
                        right: 16,
                      ),
                      width: Get.width,
                      decoration: BoxDecoration(
                        color: kwhite,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          activityController.uploadedProofs.isNotEmpty
                              ? SizedBox(
                                  height: Get.height / 3,
                                  child: Stack(
                                    children: [
                                      PageView.builder(
                                        itemCount: activityController
                                            .uploadedProofs.length,
                                        onPageChanged: (value) {
                                          controller.proofIndex.value = value;
                                          controller.update(["proof"]);
                                        },
                                        scrollDirection: Axis.horizontal,
                                        itemBuilder: (context, index) {
                                          final model = activityController
                                              .uploadedProofs[index];
                                          return Stack(
                                            children: [
                                              model.proofType == "video"
                                                  ? VideoPreviewWidget(
                                                      videoUrl: model.url,
                                                      isPortrait: true,
                                                    )
                                                  : CachedNetworkImage(
                                                      placeholder:
                                                          (context, url) =>
                                                              const Center(
                                                        child:
                                                            CircularProgressIndicator
                                                                .adaptive(),
                                                      ),
                                                      errorWidget: (context,
                                                              url, error) =>
                                                          const Icon(
                                                              Icons.error),
                                                      imageUrl: model.url,
                                                      imageBuilder: (context,
                                                          imageProvider) {
                                                        return Container(
                                                          width: Get.width,
                                                          height: 300,
                                                          decoration:
                                                              BoxDecoration(
                                                                  image:
                                                                      DecorationImage(
                                                                    image:
                                                                        NetworkImage(
                                                                      model.url,
                                                                    ),
                                                                    fit: BoxFit
                                                                        .cover,
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              10)),
                                                        );
                                                      },
                                                    ),
                                              Align(
                                                alignment:
                                                    Alignment.bottomCenter,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    GestureDetector(
                                                      onTap: () {
                                                        controller
                                                            .deleteWorkoutProof(
                                                                imageUrl:
                                                                    model.url,
                                                                postId:
                                                                    activityController
                                                                        .post_id
                                                                        .value);
                                                      },
                                                      child: Container(
                                                        margin: const EdgeInsets
                                                            .only(
                                                            left: 8,
                                                            bottom: 10),
                                                        width: 38,
                                                        height: 38,
                                                        padding:
                                                            const EdgeInsets
                                                                .all(10),
                                                        decoration:
                                                            BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                          color: const Color(
                                                                  0x991C1C1C)
                                                              .withOpacity(
                                                                  0.30),
                                                        ),
                                                        child: SvgPicture.asset(
                                                          ActivityAssets
                                                              .trashIcon,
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
                                                        margin: const EdgeInsets
                                                            .only(
                                                          right: 8,
                                                          bottom: 10,
                                                        ),
                                                        padding:
                                                            const EdgeInsets
                                                                .all(10),
                                                        decoration:
                                                            BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                          color: const Color(
                                                                  0x991C1C1C)
                                                              .withOpacity(
                                                                  0.30),
                                                        ),
                                                        child: SvgPicture.asset(
                                                          ActivityAssets
                                                              .activityCameraIcon,
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                      kheight12,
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
                                            borderRadius:
                                                BorderRadius.circular(8),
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
                                    kheight12,
                                  ],
                                ),
                          kheight12,
                          GetBuilder<ActivityController>(
                            id: "proof",
                            builder: (co) {
                              return activityController.uploadedProofs.length >
                                      1
                                  ? Container(
                                      height: 20,
                                      color: transparent,
                                      child: Center(
                                        child: AnimatedSmoothIndicator(
                                          activeIndex: activityController
                                              .proofIndex.value,
                                          count: activityController
                                              .uploadedProofs.length,
                                          effect: ScrollingDotsEffect(
                                            maxVisibleDots: 5,
                                            activeDotColor: kblack,
                                            dotColor: Color(0xffD9D9D9),
                                            dotHeight: 5,
                                            dotWidth: 5,
                                            spacing: 5,
                                          ),
                                          onDotClicked: (index) {},
                                        ),
                                      ),
                                    )
                                  : const SizedBox();
                            },
                          ),
                          Obx(() => GestureDetector(
                                onTap: () {
                                  selectCategorySheet(is_selected: true);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(35),
                                    color: Color(0xffE4F0FF),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        activityController
                                            .selectedCategoryName.value,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                          letterSpacing: -0.2,
                                          color: primaryBlue,
                                        ),
                                      ),
                                      kwidth4,
                                      Icon(
                                        Icons.keyboard_arrow_down_outlined,
                                        color: primaryBlue,
                                      )
                                    ],
                                  ),
                                ),
                              )),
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
                        ],
                      ),
                    );
                  },
                ),
                kheight12,
                _ProductDetailsWidget(),
                _TotalDurationWidget(activityController: activityController),
                kheight12,
                GetBuilder<ActivityController>(
                    id: "activities",
                    builder: (controller) {
                      return controller.activityListModel.isEmpty
                          ? SizedBox()
                          : Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 16),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: kwhite,
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        "• Workout Log",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Bounceable(
                                        onTap: () {
                                          activityController
                                                  .searchActivityListModel =
                                              activityController
                                                  .activityListModel;
                                          activityController.update();
                                          selectActivityWidget();
                                        },
                                        child: Container(
                                          width: 20,
                                          height: 20,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(6),
                                            color: const Color(0xff1114040f),
                                          ),
                                          alignment: Alignment.center,
                                          child:
                                              const Icon(Icons.add, size: 19),
                                        ),
                                      )
                                    ],
                                  ),
                                  kheight16,
                                  GetBuilder<ActivityController>(
                                    id: "activities",
                                    builder: (controller) {
                                      return controller
                                              .selectedActivityModelList.isEmpty
                                          ? SizedBox()
                                          : ListView.separated(
                                              padding: EdgeInsets.zero,
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              separatorBuilder:
                                                  (context, index) => kheight8,
                                              shrinkWrap: true,
                                              itemCount: controller
                                                  .selectedActivityModelList
                                                  .length,
                                              itemBuilder: (context, index) {
                                                final model = activityController
                                                        .selectedActivityModelList[
                                                    index];
                                                return Container(
                                                  decoration: BoxDecoration(
                                                    color: kwhite,
                                                    borderRadius: kradius8,
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Container(
                                                            height: 36,
                                                            width: 36,
                                                            padding:
                                                                EdgeInsets.all(
                                                                    6),
                                                            decoration:
                                                                BoxDecoration(
                                                              color: Color(
                                                                  0xffF1F1F0),
                                                              borderRadius:
                                                                  kradius4,
                                                            ),
                                                            child: SvgPicture
                                                                .asset(
                                                              ActivityAssets
                                                                  .routine_log_icon,
                                                            ),
                                                          ),
                                                          kwidth16,
                                                          Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              SizedBox(
                                                                width:
                                                                    Get.width /
                                                                        1.9,
                                                                child: Text(
                                                                  model
                                                                      .activityName,
                                                                  style:
                                                                      TextStyle(
                                                                    color: Color(
                                                                        0xFF1A1F26),
                                                                    fontSize:
                                                                        14,
                                                                    fontFamily:
                                                                        poppinsFont,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    letterSpacing:
                                                                        -0.24,
                                                                  ),
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                ),
                                                              ),
                                                              kheight4,
                                                              model.trackingType ==
                                                                      "Time"
                                                                  ? Row(
                                                                      children: [
                                                                        Text(
                                                                          model.timeFormat == "Hr"
                                                                              ? "Hour"
                                                                              : 'Minutes',
                                                                          style:
                                                                              const TextStyle(
                                                                            color:
                                                                                Color(0x7F1A1F26),
                                                                            fontSize:
                                                                                12,
                                                                            fontFamily:
                                                                                poppinsFont,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            letterSpacing:
                                                                                -0.21,
                                                                          ),
                                                                        ),
                                                                        Text(
                                                                          activityController
                                                                              .returnTime(
                                                                            model.selectedTime.toString(),
                                                                          ),
                                                                          style:
                                                                              const TextStyle(
                                                                            color:
                                                                                Color(0x7F1A1F26),
                                                                            fontSize:
                                                                                12,
                                                                            fontFamily:
                                                                                poppinsFont,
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
                                                                  : Row(
                                                                      children: [
                                                                        Row(
                                                                          children: [
                                                                            Text(
                                                                              model.sets.toString(),
                                                                              style: TextStyle(
                                                                                color: Color(0x7F1A1F26),
                                                                                fontSize: 12,
                                                                                fontFamily: poppinsFont,
                                                                                fontWeight: FontWeight.w500,
                                                                                letterSpacing: -0.21,
                                                                              ),
                                                                            ),
                                                                            Text(
                                                                              ' Sets',
                                                                              style: TextStyle(
                                                                                color: Color(0x7F1A1F26),
                                                                                fontSize: 12,
                                                                                fontFamily: poppinsFont,
                                                                                fontWeight: FontWeight.w500,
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
                                                                                fontSize: 12,
                                                                                fontFamily: poppinsFont,
                                                                                fontWeight: FontWeight.w500,
                                                                                letterSpacing: -0.21,
                                                                              ),
                                                                            ),
                                                                            Text(
                                                                              ' Reps',
                                                                              style: TextStyle(
                                                                                color: Color(0x7F1A1F26),
                                                                                fontSize: 12,
                                                                                fontFamily: poppinsFont,
                                                                                fontWeight: FontWeight.w500,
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
                                                          // remove activity
                                                          activityController
                                                              .selectedActivityModelList
                                                              .removeAt(index);

                                                          activityController
                                                              .deleteIndividualActivity(
                                                                  id: activityController
                                                                          .individualActivityIds[
                                                                      index]);
                                                          activityController
                                                              .update([
                                                            "activites"
                                                          ]);
                                                        },
                                                        icon: const Icon(
                                                          Icons.close,
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                );
                                              },
                                            );
                                    },
                                  ),
                                ],
                              ),
                            );
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProductDetailsWidget extends StatelessWidget {
  final activityController = Get.find<ActivityController>();
  _ProductDetailsWidget();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return activityController.product_id.value.isEmpty
          ? SizedBox()
          : activityController.is_product_loading.value
              ? Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : Column(
                  children: [
                    KContainer(
                      color: kwhite,
                      borderRadius: kradius8,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 22, horizontal: 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Workout gear",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                        letterSpacing: -0.2,
                                        fontFamily: poppinsFont,
                                        color: Color(0xff999997),
                                      ),
                                    ),
                                    kheight8,
                                    SizedBox(
                                      width: Get.width / 1.7,
                                      child: Text(
                                        activityController
                                            .productDetails.value.productName!,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 16,
                                          letterSpacing: -0.4,
                                          fontFamily: poppinsFont,
                                          color: kblack,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Stack(
                                  children: [
                                    Image.network(
                                      activityController
                                          .productDetails.value.imgUrl!,
                                      height: 82,
                                      width: 82,
                                      fit: BoxFit.cover,
                                    ).marginOnly(top: 5),
                                    Align(
                                      alignment: Alignment.topRight,
                                      child: SvgPicture.asset(
                                        ActivityAssets.gear_product_icon,
                                        height: 32,
                                        width: 34,
                                      ).marginOnly(right: 6, top: 9),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                    kheight8,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: Color(0xffB2B2B0),
                          size: 16,
                        ),
                        kwidth2,
                        Text(
                          "You will get extra coins for using workout gear",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                            letterSpacing: -0.2,
                            fontFamily: poppinsFont,
                            color: Color(0xffB2B2B0),
                          ),
                        ),
                      ],
                    ),
                    kheight12,
                  ],
                );
    });
  }
}

class _TotalDurationWidget extends StatelessWidget {
  const _TotalDurationWidget({
    required this.activityController,
  });

  final ActivityController activityController;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: kwhite,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "Time spent",
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    letterSpacing: -0.4,
                    fontFamily: poppinsFont),
              ),
              Gap(4),
              Text(
                "(hrs)",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                  color: Color(0xffB2B2B0),
                  letterSpacing: -0.4,
                  fontFamily: poppinsFont,
                ),
              ).paddingOnly(bottom: 2),
            ],
          ),
          kheight16,
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  activityController.decreaseTotalTime();
                },
                child: Container(
                  height: 30,
                  width: 30,
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Color(0xffE4F0FF),
                    shape: BoxShape.circle,
                  ),
                  child: SvgPicture.asset(
                    ActivityAssets.remove_icon,
                    color: Color(0xff2988F6),
                  ),
                ),
              ),
              kwidth16,
              Obx(() {
                return Text(
                  "${activityController.activityTotalHour.value}:${activityController.activityTotalMinute.value == 0 ? "00" : activityController.activityTotalMinute.value}",
                  style: TextStyle(
                    color: kblack,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                );
              }),
              kwidth16,
              GestureDetector(
                onTap: () {
                  activityController.increaseTotalTime();
                },
                child: Container(
                  height: 30,
                  width: 30,
                  // padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Color(0xffE4F0FF),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(
                      Icons.add,
                      color: Color(0xff2988F6),
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

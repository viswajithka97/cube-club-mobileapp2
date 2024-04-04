// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/home_page/controller/home_controller.dart';
import 'package:Dopamine.fit/home_page/models/feed_model.dart';
import 'package:Dopamine.fit/home_page/pages/widgets/comments_widget.dart';
import 'package:Dopamine.fit/post_activity/pages/widgets/gradient_text.dart';
import 'package:Dopamine.fit/utils/button_delay.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../core/asset_images.dart';
import '../../../core/constants.dart';
import '../../../profile_page/pages/widgets/profile_picture_widget.dart';
import '../../../utils/common_widgets.dart';
import '../../models/like_comment_image_model.dart';
import '../../models/report_user_model.dart';
import 'chat_video_player.dart';
import 'workout_stats_bottom_sheet.dart';

class FeedUIWidget extends StatefulWidget {
  const FeedUIWidget({
    super.key,
    required this.model,
    required this.is_from,
    required this.index,
  });

  final String is_from;
  final FeedDataModel model;
  final int index;

  @override
  State<FeedUIWidget> createState() => _FeedUIWidgetState();
}

class _FeedUIWidgetState extends State<FeedUIWidget> {
  final commentTextController = TextEditingController();
  final homeController = Get.find<HomeController>();
  final proofController = PageController(initialPage: 0);

  String formatCustomDate(DateTime date) {
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime yesterday = today.subtract(Duration(days: 1));

    if (date.isAfter(yesterday)) {
      if (date.isAfter(today)) {
        // Date is today
        return 'Today at ${DateFormat('hh:mm a').format(date)}';
      } else {
        // Date is yesterday
        return 'Yesterday at ${DateFormat('hh:mm a').format(date)}';
      }
    } else {
      // Date is before yesterday
      return '${DateFormat('MMM d, hh:mm a').format(date)}';
    }
  }

  Row _topSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            ProfilePicWidget(
              height: 48,
              width: 48,
              imageUrl: widget.model.userProfileImg ?? "",
              firstLetter: widget.model.firstName![0],
            ),
            kwidth6,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      widget.model.firstName.toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        letterSpacing: -0.4,
                        fontFamily: poppinsFont,
                        color: kblack,
                      ),
                    ),
                    kwidth4,
                    widget.is_from == "expert"
                        ? SvgPicture.asset(AssetImages.verified_icon_blue)
                        : SizedBox()
                  ],
                ),
                Gap(7),
                Text(
                  formatCustomDate(widget.model.postedAt!),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                    letterSpacing: -0.2,
                    fontFamily: poppinsFont,
                    color: Color(0xff999997),
                  ),
                )
              ],
            ),
          ],
        ),
        // category and popup menu option widget

        Row(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(35),
                color: Color(0xffE4F0FF),
              ),
              child: Center(
                child: Text(
                  widget.model.category.toString(),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    letterSpacing: -0.2,
                    color: primaryBlue,
                  ),
                ),
              ),
            ),
            kwidth4,
            _OptionsMenu(
              model: widget.model,
              is_from: widget.is_from,
            ),
          ],
        ),
      ],
    );
  }

  Row _bottomSection({required FeedDataModel model}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GetBuilder<HomeController>(
          id: "interactions",
          builder: (controller) {
            return _LikeCommentWidget(
              homeController: homeController,
              widget: widget,
              model: model,
              commentTextController: commentTextController,
              like_commentModel: widget.is_from == "expert"
                  ? homeController.isLikedPostModel
                  : homeController.isLikedPostModel1,
            );
          },
        ),
        widget.model.activityDetails!.isNotEmpty
            ? Bounceable(
                onTap: () {
                  // log(widget.model.postType);
                  buttonOntapDelayMethod(ontap: () {
                    workoutActivityBottomSheet(widget.model);
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(35),
                    color: widget.model.skuCode != null
                        ? kblack
                        : Color(0xffF7F5F2),
                  ),
                  child: widget.model.skuCode != null
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(HomePageAssets.view_routine_icon),
                            kwidth4,
                            GradientText(
                              text: "See routine",
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                letterSpacing: -0.4,
                                fontFamily: poppinsFont,
                              ),
                            )
                          ],
                        )
                      : Center(
                          child: Text(
                            "View Log",
                            style: TextStyle(
                              color: kblack,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              fontFamily: poppinsFont,
                            ),
                          ),
                        ),
                ),
              )
            : widget.model.skuCode != null
                ? Bounceable(
                    onTap: () {
                      buttonOntapDelayMethod(ontap: () {
                        workoutActivityBottomSheet(widget.model);
                      });
                    },
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(35),
                        color: kblack,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(HomePageAssets.view_routine_icon),
                        ],
                      ),
                    ),
                  )
                : SizedBox()
      ],
    );
  }

  Column _imageWidget() {
    return Column(
      children: [
        Container(
          height: Get.height / 2.2,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          child: Stack(
            children: [
              PageView.builder(
                controller: proofController,
                onPageChanged: (value) {
                  final ind = homeController.postCount.indexWhere(
                    (element) => element.postId == widget.model.id,
                  );

                  if (ind != -1) {
                    homeController.postCount[ind] = ImgIndex(
                      postId: widget.model.id!,
                      index: value,
                    );
                    homeController.update(["post-index"]);
                  }
                },
                scrollDirection: Axis.horizontal,
                itemCount: widget.model.proofs!.length,
                itemBuilder: (context, indexx) {
                  return Stack(
                    children: [
                      widget.model.proofs![indexx].type == "video"
                          ? ChatVideoPlayerPreview(
                              videoUrl: widget.model.proofs![indexx].proof!,
                              isPortrait: true,
                              isFeedPage: true,
                              model: widget.model,
                            )
                          : _proofImageWidget(widget.model, indexx),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
        kheight12,
        GetBuilder<HomeController>(
          id: "post-index",
          builder: (controller) {
            return widget.model.proofs!.length > 1
                ? Container(
                    color: kwhite,
                    child: Center(
                      child: AnimatedSmoothIndicator(
                        activeIndex: controller.checkPostIndex(
                            widget.model.id!, widget.is_from),
                        count: widget.model.proofs!.length,
                        effect: ScrollingDotsEffect(
                          maxVisibleDots: 5,
                          activeDotColor: Color(0xff666664),
                          dotColor: Color(0xffD9D9D9),
                          dotHeight: 5,
                          dotWidth: 5,
                          spacing: 5,
                        ),
                        onDotClicked: (index) {},
                      ),
                    ),
                  )
                : SizedBox();
          },
        ),
      ],
    );
  }

  Stack _proofImageWidget(FeedDataModel model, int indexx) {
    return Stack(
      children: [
        GestureDetector(
          onTap: () {},
          child: Container(
            width: Get.width,
            height: Get.height / 2.2,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                10,
              ),
              image: DecorationImage(
                image: CachedNetworkImageProvider(
                    model.proofs![indexx].proof.toString()),
                fit: BoxFit.cover,
              ),
            ),
            alignment: Alignment.bottomLeft,
            child: model.duration == null
                ? SizedBox()
                : Padding(
                    padding: const EdgeInsets.only(left: 16, bottom: 16),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          HomePageAssets.dose_time_spent_icon,
                          color: kwhite,
                          height: 30,
                        ),
                        kwidth10,
                        _timeSpentWidget(model)
                      ],
                    ),
                  ),
          ),
        ),
        // Container(
        //   height: Get.height / 2.2,
        //   decoration: BoxDecoration(
        //     gradient: LinearGradient(
        //         begin: Alignment.topCenter,
        //         end: Alignment.bottomCenter,
        //         colors: [
        //           kblack.withOpacity(0.6),
        //           transparent,
        //           transparent,
        //           transparent,
        //           kblack.withOpacity(0.8),
        //         ]),
        //     borderRadius: BorderRadius.circular(10),
        //   ),
        //   //new
        //   padding: EdgeInsets.only(bottom: 14, left: 17),
        // ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _topSection(),
        kheight14,
        Text(
          widget.model.description.toString(),
          style: TextStyle(
            color: kblack,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
        ),
        kheight14,
        widget.model.proofs!.isEmpty ? SizedBox() : _imageWidget(),
        kheight14,
        _bottomSection(model: widget.model)
      ],
    );
  }

  Widget _timeSpentWidget(FeedDataModel model) {
    String text =
        homeController.convertMinutesToHours(model.duration.toString());

// Splitting the text into words
    List<String> words = text.split(' ');

// Checking if there are at least two words to style the second one
    if (text.isEmpty) {
      return Text("N/A");
    } else {
      if (words.length >= 2) {
        return RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: words[0] + ' ', // First word with original style
                style: TextStyle(
                  color: kwhite,
                  fontSize: 28,
                  fontFamily: 'Outfit',
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.12,
                ),
              ),
              TextSpan(
                text: words[1] + ' ', // Second word with a different style
                style: TextStyle(
                  color: kwhite,
                  fontSize: 14,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.56,
                ),
              ),
              // If there are more words, add them here
              if (words.length > 2)
                TextSpan(
                  text: words.sublist(2).join(' '),
                  style: TextStyle(
                      // You can continue with the original style or define a new one
                      ),
                ),
            ],
          ),
        );
      } else {
        // If there is only one word or none, just return a normal Text widget
        return Text(
          text,
          style: TextStyle(
              // Your original style
              ),
        );
      }
    }
  }
}

class _LikeCommentWidget extends StatelessWidget {
  const _LikeCommentWidget({
    required this.homeController,
    required this.widget,
    required this.commentTextController,
    required this.like_commentModel,
    required this.model,
  });

  final HomeController homeController;
  final FeedUIWidget widget;
  final FeedDataModel model;
  final TextEditingController commentTextController;
  final List<PostLikedModel> like_commentModel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _ImgTextWidget(
          img: like_commentModel.isEmpty
              ? HomePageAssets.like_icon
              : like_commentModel[widget.index].is_liked == 1
                  ? HomePageAssets.like_icon
                  : HomePageAssets.like_icon_disabled,
          count: like_commentModel.isEmpty
              ? ""
              : like_commentModel[widget.index].is_liked_count == 0
                  ? ""
                  : like_commentModel[widget.index].is_liked_count.toString(),
          ontap: () {
            log("post id" + like_commentModel[widget.index].postId.toString());
            if (like_commentModel[widget.index].is_liked == 1) {
              like_commentModel[widget.index].is_liked = 0;
              like_commentModel[widget.index].is_liked_count -= 1;
              homeController.update(["interactions"]);
              log("is liked ${like_commentModel[widget.index].is_liked_count}");
            } else {
              like_commentModel[widget.index].is_liked = 1;
              like_commentModel[widget.index].is_liked_count += 1;
              homeController.update(["interactions"]);
              log("not liked ${like_commentModel[widget.index].is_liked}");
              log("not liked count ${like_commentModel[widget.index].is_liked_count}");
            }

            homeController.likePost(
              post_id: model.id!,
              is_liked: like_commentModel[widget.index].is_liked,
              userId: model.userId!,
              is_from: widget.is_from,
            );
          },
        ),
        kwidth12,
        _ImgTextWidget(
          ontap: () {
            homeController.getComments(
              post_id: model.id!,
            );
            homeController.commentId.value = 0;
            homeController.commentViewMoreIndex = null;

            commentWidget(model, commentTextController);
          },
          img: like_commentModel.isEmpty
              ? HomePageAssets.comment_icon
              : like_commentModel[widget.index].is_commented == 1
                  ? HomePageAssets.comment_icon
                  : HomePageAssets.comment_icon_disabled,
          count: like_commentModel.isEmpty
              ? ""
              : like_commentModel[widget.index].is_commented_count == 0
                  ? ""
                  : like_commentModel[widget.index]
                      .is_commented_count
                      .toString(),
        ),
      ],
    );
  }
}

class _ImgTextWidget extends StatelessWidget {
  const _ImgTextWidget(
      {required this.img, required this.count, required this.ontap});

  final String img, count;
  final VoidCallback ontap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 50),
        constraints: BoxConstraints(minWidth: count == "" ? 0 : 65),
        padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        decoration: BoxDecoration(
          color: Color(0xffF7F5F2),
          border: Border.all(
            width: 2,
            color: Color(0xffE9E7E4),
          ),
          borderRadius: BorderRadius.circular(49),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SvgPicture.asset(
              img,
              height: 21,
              width: 18,
            ),
            count == "" ? SizedBox() : kwidth4,
            count == ""
                ? SizedBox()
                : Text(
                    count,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: kblack,
                      fontFamily: poppinsFont,
                    ),
                  )
          ],
        ),
      ),
    );
  }
}

class _OptionsMenu extends StatefulWidget {
  _OptionsMenu({required this.model, required this.is_from});

  final String is_from;
  final FeedDataModel model;

  @override
  State<_OptionsMenu> createState() => _OptionsMenuState();
}

class _OptionsMenuState extends State<_OptionsMenu> {
  final homeController = Get.find<HomeController>();
  PageController pageController = PageController(initialPage: 0);
  final userController = Get.find<UserController>();

  Future _reportSomethingElseBottomSheet(List<Reason> model, int postId,
      String userName, PageController pageController) {
    return Get.bottomSheet(
      isScrollControlled: true,
      Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Color(0xFFF7F7F7),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        height: Get.height / 1.1,
        child: Column(
          children: [
            Container(
              width: 62,
              height: 4,
              decoration: ShapeDecoration(
                color: Color(0xFFE0E0E0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            kheight16,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  HomePageAssets.report_user_icon,
                ),
                kwidth6,
                Text(
                  'Report',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    height: 0,
                  ),
                ),
              ],
            ),
            kheight25,
            Text(
              'What do you want to report about this account?',
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            kheight8,
            SizedBox(
              width: 343,
              child: Text(
                'Your report is anonymous, except if you’re reporting an intellectual property infringement. If someone is in immediate danger, call the local emergency service - don’t wait.',
                style: TextStyle(
                  color: Color(0xFF6A7079),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.24,
                ),
              ),
            ),
            kheight40,
            GetBuilder<HomeController>(
                id: "report",
                builder: (controller) {
                  return SizedBox(
                    height: 400,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: model.length,
                      itemBuilder: (context, index) {
                        final modell = model[index];
                        return Bounceable(
                          onTap: () {
                            controller.selectedReasonModel.value = modell;
                            controller.update(["report"]);
                          },
                          child: SizedBox(
                            width: Get.width,
                            height: 64,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      modell.reason.toString(),
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: -0.32,
                                      ),
                                    ),
                                  ],
                                ),
                                controller.selectedReasonModel.value == modell
                                    ? SvgPicture.asset(
                                        HomePageAssets.radio_button_active)
                                    : SvgPicture.asset(
                                        HomePageAssets.radio_button_inactive)
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }),
            Spacer(),
            Bounceable(
              onTap: () {
                if (homeController.selectedReasonModel.value.id == 0) {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return WarningDialog(
                        description: 'Please select a report reason',
                        btnTitle: 'Okay',
                        onTap: () {
                          Get.back();
                        },
                      );
                    },
                  );
                } else {
                  homeController.reportPost(
                    postId: postId,
                    reportReasonId: homeController.selectedReasonModel.value.id,
                  );

                  Get.back();

                  _reportSuccessBottomSheet(
                      userName: userName, pageController: pageController);
                }
              },
              child: Container(
                width: Get.width,
                margin: EdgeInsets.only(bottom: 16),
                height: 52,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: kblack,
                ),
                alignment: Alignment.center,
                child: Text(
                  'Submit Report',
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.32,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future _reportSuccessBottomSheet(
      {required String userName, required PageController pageController}) {
    return Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Color(0xFFF7F7F7),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        height: Get.height / 2.2,
        child: PageView(
          controller: pageController,
          children: [
            Column(
              children: [
                Container(
                  width: 62,
                  height: 4,
                  decoration: ShapeDecoration(
                    color: Color(0xFFE0E0E0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                kheight40,
                Container(
                  width: 72,
                  height: 72,
                  padding: EdgeInsets.all(20),
                  decoration: ShapeDecoration(
                    color: Color(0xFFFFCDB8),
                    shape: StarBorder.polygon(
                      sides: 6,
                    ),
                  ),
                  child: SvgPicture.asset(HomePageAssets.done_icon),
                ),
                kheight20,
                Text(
                  'Thank you for letting us know',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    height: 0,
                  ),
                ),
                kheight10,
                SizedBox(
                  width: 343,
                  child: Text(
                    'Your feedback is important in helping us keep the Cube Club community safe.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF6A7079),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.24,
                    ),
                  ),
                ),
                kheight25,
                Spacer(),
                Bounceable(
                  onTap: () {
                    Get.back();
                    Fluttertoast.showToast(
                      webPosition: "bottom",
                      msg: "Report Submitted Successfully",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.BOTTOM,
                      timeInSecForIosWeb: 2,
                      backgroundColor: Colors.grey.shade300,
                      textColor: primaryBGCharcoal,
                      fontSize: 12.0,
                    );
                    // pageController2.animateToPage(
                    //   1,
                    //   duration: Duration(milliseconds: 300),
                    //   curve: Curves.linear,
                    // );
                  },
                  child: Container(
                    width: Get.width,
                    margin: EdgeInsets.only(bottom: 16),
                    height: 52,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: kblack,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'Done',
                      style: TextStyle(
                        color: primaryColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.32,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Column(
              children: [
                Container(
                  width: 62,
                  height: 4,
                  decoration: ShapeDecoration(
                    color: Color(0xFFE0E0E0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                kheight40,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        pageController.animateToPage(
                          0,
                          duration: Duration(milliseconds: 300),
                          curve: Curves.linear,
                        );
                      },
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: kblack,
                      ),
                    ),
                    Text(
                      'Support actions ',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        height: 0,
                      ),
                    ),
                    kwidth10,
                  ],
                ),
                kheight30,
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'What else you would like to do',
                    style: TextStyle(
                      color: Color(0xFF1A1F26),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.32,
                    ),
                  ),
                ),
                kheight8,
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'We wont let them know if u take any of these actions.',
                    style: TextStyle(
                      color: Color(0xFF6A7079),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.24,
                    ),
                  ),
                ),
                kheight30,
                Row(
                  children: [
                    SvgPicture.asset(
                      HomePageAssets.block_user_icon,
                    ),
                    kwidth10,
                    Text(
                      'Unfollow ${userName}',
                      style: TextStyle(
                        color: Color(0xFFFF4040),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.32,
                      ),
                    )
                  ],
                ),
                kheight30,
                Row(
                  children: [
                    SvgPicture.asset(
                      HomePageAssets.mute_report_icon,
                    ),
                    kwidth10,
                    Text(
                      'Mute $userName',
                      style: TextStyle(
                        color: Color(0xFFFF4040),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.32,
                      ),
                    )
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int>(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(12),
        bottomLeft: Radius.circular(12),
        bottomRight: Radius.circular(12),
      )),
      icon: const Icon(Icons.more_vert, color: kblack),
      onSelected: (item) {
        if (item == 0) {
          log("First Item" + item.toString());
          _reportSomethingElseBottomSheet(
            homeController.reportUserModel[1].reasons!,
            widget.model.id!,
            widget.model.firstName.toString(),
            pageController,
          );
        } else {
          log("Second Item" + item.toString());
          if (widget.model.userId == userController.user.value.userId) {
            homeController.deletePost(
              postId: widget.model.id!,
              is_from: widget.is_from,
            );
          } else {
            homeController.hidePost(
              archUserId: widget.model.userId!,
              postId: widget.model.id!,
              is_from: widget.is_from,
            );
          }
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem<int>(
          value: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Report',
                style: TextStyle(
                  color: Color(0xFFFF4040),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.32,
                ),
              ),
              kwidth5,
              Padding(
                padding: const EdgeInsets.all(0),
                child: SvgPicture.asset(
                  HomePageAssets.report_user_icon,
                ),
              )
            ],
          ),
        ),
        PopupMenuItem<int>(
          value: 1,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                widget.model.userId == userController.user.value.userId
                    ? "Delete          "
                    : 'Hide this post',
                style: TextStyle(
                  color: Color(0xFF1A1F26),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.32,
                ),
              ),
              kwidth5,
              widget.model.userId == userController.user.value.userId
                  ? Icon(
                      Icons.delete,
                      color: kblack,
                    )
                  : SvgPicture.asset(
                      HomePageAssets.mute_report_icon,
                      color: kblack,
                    )
            ],
          ),
        ),
      ],
    );
  }
}

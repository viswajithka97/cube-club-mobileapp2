// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/home_page/controller/home_controller.dart';
import 'package:Dopamine.fit/home_page/models/feed_model.dart';
import 'package:Dopamine.fit/home_page/pages/widgets/comments_widget.dart';
import 'package:Dopamine.fit/utils/button_delay.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../core/asset_images.dart';
import '../../../core/constants.dart';
import '../../../profile_page/pages/widgets/profile_picture_widget.dart';
import 'chat_video_player.dart';
import 'workout_stats_bottom_sheet.dart';

class FeedUIWidget extends StatefulWidget {
  const FeedUIWidget({super.key, required this.model});

  final FeedDataModel model;

  @override
  State<FeedUIWidget> createState() => _FeedUIWidgetState();
}

class _FeedUIWidgetState extends State<FeedUIWidget> {
  final homeController = Get.find<HomeController>();
  final commentTextController = TextEditingController();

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
              imageUrl: widget.model.userProfileImg.toString(),
              firstLetter: "",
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
                    SvgPicture.asset(AssetImages.verified_icon_blue)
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
            _OptionsMenu(model: widget.model),
          ],
        ),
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

  Row _bottomSection({required FeedDataModel model}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            _ImgTextWidget(
              img: HomePageAssets.like_icon,
              count: widget.model.likes.toString(),
              ontap: () {
                homeController.likePost(
                  post_id: model.id!,
                  is_liked: model.isLiked!,
                  userId: model.userId!,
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
              img: HomePageAssets.comment_icon,
              count: widget.model.comments.toString(),
            ),
          ],
        ),
        widget.model.activityDetails!.isNotEmpty
            ? Bounceable(
                onTap: () {
                  buttonOntapDelayMethod(ontap: () {
                    workoutActivityBottomSheet(widget.model);
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(35),
                    color: Color(0xffF7F5F2),
                  ),
                  child: Center(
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
                onPageChanged: (value) {
                  // final ind = challengeController.postCount.indexWhere(
                  //   (element) => element.postId == model.id,
                  // );

                  // if (ind != -1) {
                  //   challengeController.postCount[ind] = ImgIndex(
                  //     postId: model.id,
                  //     index: value,
                  //   );
                  //   challengeController.update();
                  // }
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
      ],
    );
  }

  Stack _proofImageWidget(FeedDataModel model, int indexx) {
    return Stack(
      children: [
        Container(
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
}

class _ImgTextWidget extends StatelessWidget {
  final VoidCallback ontap;
  final String img, count;
  const _ImgTextWidget(
      {required this.img, required this.count, required this.ontap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Row(
        children: [
          SvgPicture.asset(img),
          kwidth4,
          Text(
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
    );
  }
}

class _OptionsMenu extends StatelessWidget {
  _OptionsMenu({required this.model});

  final FeedDataModel model;
  final userController = Get.find<UserController>();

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
          // _reportSomethingElseBottomSheet(
          //     myInfoController.reportUserModel[1].reasons!,
          //     model.id,
          //     model.userName.toString());
        } else {
          log("Second Item" + item.toString());
          //   if (model.userId == userController.user.value.userId) {
          //     challengeController.hidePost(
          //         archUserId: model.userId,
          //         postId: model.id,
          //         isDelete: true);
          //   } else {
          //     challengeController.hidePost(
          //       archUserId: model.userId,
          //       postId: model.id,
          //       isDelete: false,
          //     );
          //   }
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
                model.userId == userController.user.value.userId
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
              model.userId == userController.user.value.userId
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

// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/home_page/models/feed_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../core/asset_images.dart';
import '../../../core/constants.dart';
import '../../../profile_page/pages/widgets/profile_picture_widget.dart';

class FeedUIWidget extends StatelessWidget {
  final FeedDataModel model;
  const FeedUIWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _topSection(),
        kheight14,
      ],
    );
  }

  Row _topSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            ProfilePicWidget(
              height: 48,
              width: 48,
              imageUrl: model.userProfileImg.toString(),
              firstLetter: "",
            ),
            kwidth6,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      model.firstName.toString(),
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
                  formatCustomDate(model.postedAt!),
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
                  model.category!,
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
            _OptionsMenu(model: model),
          ],
        ),
      ],
    );
  }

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
}

class _OptionsMenu extends StatelessWidget {
  final FeedDataModel model;
  _OptionsMenu({required this.model});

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

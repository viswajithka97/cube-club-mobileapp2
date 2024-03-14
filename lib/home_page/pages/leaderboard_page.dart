import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/core/constants.dart';
import 'package:Dopamine.fit/profile_page/pages/widgets/profile_picture_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../utils/common_widgets.dart';

class LeaderBoardPage extends StatelessWidget {
  LeaderBoardPage({super.key});

  final userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor1,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            _TopParticipantsWidget(),
            kheight12,
            // top three users
            _Top3Widget(userController: userController),
            kheight12,
            _MyPointWidget(userController: userController),
            kheight12,
            _RestUsersWidget(
              userController: userController,
            )
          ],
        ),
      ),
    );
  }
}

class _RestUsersWidget extends StatelessWidget {
  final UserController userController;
  const _RestUsersWidget({required this.userController});

  @override
  Widget build(BuildContext context) {
    return KContainer(
      borderRadius: kradius8,
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      color: kwhite,
      child: ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) => _UserDetailsWidget(
          name: userController.user.value.firstName!,
          count: "${index + 1}",
          workout_count: 76,
          coins: userController.user.value.totalCoins.toString(),
          is_black: true,
          is_leading: index == 0 ? true : false,
          profile_img: userController.user.value.userProfileImage.toString(),
        ),
        separatorBuilder: (context, index) => kheight12,
        itemCount: 25,
      ),
    );
  }
}

class _MyPointWidget extends StatelessWidget {
  final UserController userController;
  const _MyPointWidget({required this.userController});

  @override
  Widget build(BuildContext context) {
    return KContainer(
      borderRadius: kradius8,
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      color: kwhite,
      child: _UserDetailsWidget(
        name: userController.user.value.firstName!,
        count: "75",
        workout_count: 76,
        coins: userController.user.value.totalCoins.toString(),
        is_black: true,
        is_leading: true,
        profile_img: userController.user.value.userProfileImage.toString(),
      ),
    );
  }
}

class _Top3Widget extends StatelessWidget {
  const _Top3Widget({
    required this.userController,
  });

  final UserController userController;

  @override
  Widget build(BuildContext context) {
    return KContainer(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      borderRadius: kradius8,
      color: kblack,
      child: ListView.separated(
          padding: EdgeInsets.only(bottom: 4),
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return _UserDetailsWidget(
              name: userController.user.value.firstName!,
              count: "${index + 1}",
              workout_count: 76,
              coins: userController.user.value.totalCoins!.toString(),
              is_leading: true,
              profile_img:
                  userController.user.value.userProfileImage.toString(),
            );
          },
          separatorBuilder: (context, index) => kheight14,
          itemCount: 3),
    );
  }
}

class _UserDetailsWidget extends StatelessWidget {
  final String name, count, coins, profile_img;
  final int workout_count;
  final bool is_black, is_leading;

  const _UserDetailsWidget({
    required this.name,
    required this.count,
    required this.workout_count,
    required this.coins,
    this.is_black = false,
    this.is_leading = false,
    required this.profile_img,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              is_leading
                  ? LeaderBoardAssets.green_top_arrow
                  : LeaderBoardAssets.red_down_arrow,
            ),
            kwidth2,
            Text(
              "0$count",
              style: TextStyle(
                color: is_black ? kblack : kwhite,
                fontWeight: FontWeight.w600,
                fontSize: 14,
                letterSpacing: -0.2,
                fontFamily: poppinsFont,
              ),
            ),
            Gap(21),
            ProfilePicWidget(
              height: 42,
              width: 42,
              imageUrl: profile_img,
              firstLetter: name[0],
            ),
            kwidth6,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: is_black ? kblack : kwhite,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    letterSpacing: -0.2,
                    fontFamily: poppinsFont,
                  ),
                ),
                Gap(8),
                Text(
                  "$workout_count workouts",
                  style: TextStyle(
                    color: Color(0xffA6A6A6),
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    letterSpacing: -0.4,
                    fontFamily: poppinsFont,
                  ),
                ),
              ],
            ),
          ],
        ),

        // coins section,
        Row(
          children: [
            Text(
              coins,
              style: TextStyle(
                color: is_black ? kblack : kwhite,
                fontWeight: FontWeight.w600,
                fontSize: 16,
                letterSpacing: -0.4,
                fontFamily: poppinsFont,
              ),
            ),
            Gap(4),
            Image.asset(
              AssetImages.coinsIcon,
              height: 16,
              width: 16,
            )
          ],
        )
      ],
    );
  }
}

class _TopParticipantsWidget extends StatelessWidget {
  const _TopParticipantsWidget();

  @override
  Widget build(BuildContext context) {
    return KContainer(
      color: kwhite,
      height: 45,
      borderRadius: kradius8,
      padding: EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Top Participants",
            style: TextStyle(
              color: kblack,
              fontWeight: FontWeight.w700,
              fontSize: 16,
              letterSpacing: -0.4,
              fontFamily: poppinsFont,
            ),
          ),
          Row(
            children: [
              Text(
                "June",
                style: TextStyle(
                  color: primaryBlue,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  letterSpacing: -0.2,
                  fontFamily: poppinsFont,
                ),
              ),
              kwidth2,
              Icon(
                Icons.keyboard_arrow_down_outlined,
                color: primaryBlue,
              )
            ],
          )
        ],
      ),
    );
  }
}

import 'dart:developer';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/core/constants.dart';
import 'package:Dopamine.fit/home_page/models/leaderboard_model.dart';
import 'package:Dopamine.fit/profile_page/pages/widgets/profile_picture_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../utils/common_widgets.dart';
import '../controller/home_controller.dart';

class LeaderBoardPage extends StatefulWidget {
  LeaderBoardPage({super.key});

  @override
  State<LeaderBoardPage> createState() => _LeaderBoardPageState();
}

class _LeaderBoardPageState extends State<LeaderBoardPage> {
  final homeController = Get.find<HomeController>();

  @override
  void initState() {
    super.initState();
    homeController.getLeaderBoardData();
  }

  final userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor1,
      body: GetBuilder<HomeController>(
          id: "leaderboard",
          builder: (controller) {
            return controller.leaderBoardData.isEmpty
                ? Center(
                    child: CircularProgressIndicator.adaptive(),
                  )
                : SingleChildScrollView(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _TopParticipantsWidget(),
                        kheight12,
                        // top three users
                        _Top3Widget(model: controller.leaderBoardData),
                        kheight12,

                        controller.leaderBoardData
                                .where(
                                  (element) =>
                                      element.userId.toString() ==
                                      userController.user.value.userId
                                          .toString(),
                                )
                                .toList()
                                .isEmpty
                            ? SizedBox()
                            : _MyPointWidget(
                                model: controller.leaderBoardData
                                    .where(
                                      (element) =>
                                          element.userId.toString() ==
                                          userController.user.value.userId
                                              .toString(),
                                    )
                                    .toList()
                                    .first,
                                position: controller.leaderBoardData.indexWhere(
                                      (element) =>
                                          element.userId.toString() ==
                                          userController.user.value.userId
                                              .toString(),
                                    ) +
                                    1,
                              ),
                        kheight12,
                        _RestUsersWidget(
                          model: controller.leaderBoardData,
                        )
                      ],
                    ),
                  );
          }),
    );
  }
}

class _RestUsersWidget extends StatelessWidget {
  final List<LeaderBoardModel> model;
  const _RestUsersWidget({required this.model});

  @override
  Widget build(BuildContext context) {
    return KContainer(
      borderRadius: kradius8,
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      color: kwhite,
      child: ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, count) {
          final index = count + 3;
          return _UserDetailsWidget(
            name: model[index].firstName!,
            count: "${index + 1}",
            workout_count: model[index].totalActivities!,
            coins: model[index].totalCoins.toString(),
            is_black: true,
            is_leading: index == 0 ? true : false,
            profile_img: model[index].userProfileImage ?? "",
          );
        },
        separatorBuilder: (context, index) => kheight12,
        itemCount: model.length - 3,
      ),
    );
  }
}

class _MyPointWidget extends StatelessWidget {
  final LeaderBoardModel model;
  final int position;
  const _MyPointWidget({required this.model, required this.position});

  @override
  Widget build(BuildContext context) {
    return KContainer(
      borderRadius: kradius8,
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      color: kwhite,
      child: _UserDetailsWidget(
        name: model.firstName!,
        count: position > 9 ? "$position" : "$position",
        workout_count: model.totalActivities!,
        coins: model.totalCoins.toString(),
        is_black: true,
        is_leading: position > 20 ? false : true,
        profile_img: model.userProfileImage ?? "",
      ),
    );
  }
}

class _Top3Widget extends StatelessWidget {
  const _Top3Widget({
    required this.model,
  });

  final List<LeaderBoardModel> model;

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
            name: model[index].firstName!,
            count: "${index + 1}",
            workout_count: model[index].totalActivities!,
            coins: model[index].totalCoins!.toString(),
            is_leading: true,
            profile_img: model[index].userProfileImage ?? "",
          );
        },
        separatorBuilder: (context, index) => kheight14,
        itemCount: model.length > 3 ? 3 : model.length,
      ),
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
              int.parse(count) > 9 ? count : "0$count",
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

class _TopParticipantsWidget extends StatefulWidget {
  _TopParticipantsWidget();

  @override
  State<_TopParticipantsWidget> createState() => _TopParticipantsWidgetState();
}

class _TopParticipantsWidgetState extends State<_TopParticipantsWidget> {
  String dropdownValue = 'Last 7 days';

  final homeController = Get.find<HomeController>();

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
          DropdownButton<String>(
            value: dropdownValue,
            icon: Icon(
              Icons.arrow_drop_down,
              color: primaryBlue,
            ),
            underline: SizedBox(),
            onChanged: (String? newValue) {
              setState(() {
                dropdownValue = newValue!;

                if (newValue == "Global") {
                  homeController.getLeaderBoardData(is_global: true);
                } else {
                  homeController.getLeaderBoardData(
                    days: dropdownValue == "Last 7 days" ? 7 : 30,
                  );
                }

                log(dropdownValue);
              });
            },
            items: <String>[
              'Last 7 days',
              'Last 30 days',
              'Global',
            ].map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(
                  value,
                  style: TextStyle(
                    color: primaryBlue,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    letterSpacing: -0.2,
                    fontFamily: poppinsFont,
                  ),
                ),
              );
            }).toList(),
          )
          // Row(
          //   children: [
          //     Text(
          //       "Last 7 days",
          //       style: TextStyle(
          // color: primaryBlue,
          // fontWeight: FontWeight.w600,
          // fontSize: 14,
          // letterSpacing: -0.2,
          // fontFamily: poppinsFont,
          //       ),
          //     ),
          //     kwidth2,
          //     Icon(
          //       Icons.keyboard_arrow_down_outlined,
          //       color: primaryBlue,
          //     )
          //   ],
          // )
        ],
      ),
    );
  }
}

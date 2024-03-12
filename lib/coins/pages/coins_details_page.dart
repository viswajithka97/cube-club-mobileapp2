import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/asset_image_path.dart';
import 'package:Dopamine.fit/core/constants.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CoinsDetailPage extends StatelessWidget {
  CoinsDetailPage({super.key});

  final userController = Get.find<UserController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor1,
      appBar: AppBar(
        title: Text(
          "Cube Coins",
          style: TextStyle(
            color: kblack,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.4,
            fontFamily: poppinsFont,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(120),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Total",
                  style: TextStyle(
                    color: Color(0xff807F7D),
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.4,
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Image.asset(
                      "assets/icons/cube_coins.png",
                      height: 56,
                      width: 56,
                    ),
                    Gap(13),
                    Text(
                      userController.user.value.totalCoins.toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 48,
                        letterSpacing: -0.4,
                        fontFamily: poppinsFont,
                      ),
                    ),
                    Gap(2),
                    Text(
                      "CubeCoins",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        letterSpacing: -0.4,
                        fontFamily: poppinsFont,
                        color: Color(0xff807F7D),
                      ),
                    ).marginOnly(bottom: 10),
                  ],
                ),
                Gap(13),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: ListView.separated(
          itemCount: 10,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 21),
              decoration: BoxDecoration(
                color: kwhite,
                borderRadius: kradius16,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Strength",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: kblack,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      Gap(8),
                      Row(
                        children: [
                          Text(
                            "6 workouts",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                              letterSpacing: -0.4,
                              color: kblack.withOpacity(0.4),
                            ),
                          ),
                          Gap(16),
                          Text(
                            "Yesterday at 10:24 pm",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                              letterSpacing: -0.4,
                              color: kblack.withOpacity(0.4),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        "+5",
                        style: TextStyle(
                          color: kblack,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.4,
                        ),
                      ),
                      kwidth4,
                      Image.asset(
                        AssetImages.coinsPath,
                        height: 24,
                        width: 24,
                      )
                    ],
                  )
                ],
              ),
            );
          },
          separatorBuilder: (context, index) => kheight12,
        ),
      ),
    );
  }
}

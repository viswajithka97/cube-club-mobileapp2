import 'package:Dopamine.fit/coins/controller/coin_controller.dart';
import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/core/constants.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CoinsDetailPage extends StatelessWidget {
  CoinsDetailPage({super.key});

  final userController = Get.find<UserController>();
  final coinsController = Get.put(CoinController());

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
                      AssetImages.coinsIcon,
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
        child: GetBuilder<CoinController>(initState: (state) {
          coinsController.getCoinsTrack();
        }, builder: (controller) {
          return controller.is_loading
              ? Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : ListView.separated(
                  itemCount: controller.coinTrackList.length,
                  itemBuilder: (context, index) {
                    final model = controller.coinTrackList[index];
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 16),
                      padding:
                          EdgeInsets.symmetric(horizontal: 14, vertical: 21),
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
                                model.category.toString(),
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
                                    "${model.totalWorkouts} workouts",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                      letterSpacing: -0.4,
                                      color: kblack.withOpacity(0.4),
                                    ),
                                  ),
                                  Gap(16),
                                  Text(
                                    formatDate(model.createdAt!),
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
                                "+${model.coinsChange}",
                                style: TextStyle(
                                  color: kblack,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.4,
                                ),
                              ),
                              kwidth4,
                              Image.asset(
                                AssetImages.coinsIcon,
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
                );
        }),
      ),
    );
  }

  String formatDate(DateTime date) {
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime yesterday = today.subtract(Duration(days: 1));

    if (date.isAfter(yesterday)) {
      if (date.isAfter(today)) {
        return 'Today ${DateFormat('hh:mm a').format(date)}';
      } else {
        return 'Yesterday ${DateFormat('hh:mm a').format(date)}';
      }
    } else if (date.year == now.year) {
      return DateFormat('dd MMM').format(date);
    } else {
      return DateFormat('dd MMM yy').format(date);
    }
  }
}

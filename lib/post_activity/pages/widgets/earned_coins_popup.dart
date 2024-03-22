// ignore_for_file: deprecated_member_use

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/post_activity/pages/widgets/gradient_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../../utils/common_widgets.dart';

void earnedCoinsPopup({
  required BuildContext context,
  required int earned_coins,
  required int total_coins,
}) {
  final userController = Get.find<UserController>();
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) => Dialog(
      // insetPadding: EdgeInsets.all(16),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
      child: Container(
        // padding: EdgeInsets.all(8),
        width: Get.width,
        decoration: BoxDecoration(
          color: kwhite,
          shape: BoxShape.rectangle,
          image: DecorationImage(
            image: AssetImage(ActivityAssets.earned_popup_bg),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min, // To make the card compact
            children: [
              const Text(
                'Activity posted',
                style: TextStyle(
                  color: Color(0xFF1B1B1B),
                  fontSize: 26,
                  fontFamily: poppinsFont,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.4,
                ),
              ),
              kheight12,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(ActivityAssets.coins_earned),
                  kwidth2,
                  GradientText(
                    text: earned_coins.toString(),
                  ),
                ],
              ),
              Gap(5),
              Text(
                "Cube coins Earned",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  letterSpacing: -0.4,
                  fontFamily: poppinsFont,
                ),
              ),
              kheight12,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(61),
                  border: Border.all(
                    color: Color(0xff999997),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      AssetImages.coinsIcon,
                      height: 21,
                      width: 21,
                    ),
                    kwidth8,
                    Text(
                      "Total $total_coins Cubecoins",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                        letterSpacing: -0.4,
                      ),
                    )
                  ],
                ),
              ),
              kheight25,
              SizedBox(
                width: 163,
                height: 44,
                child: PrimaryButton(
                  title: "Done",
                  onTap: () async {
                    // setting values to zero
                    userController.earnedCoins.value = 0;
                    userController.userTotalCoins.value = 0;

                    Get.back();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

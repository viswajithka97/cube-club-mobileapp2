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

void gearCashBackPopup({
  required BuildContext context,
  required int earned_coins,
  required int gear_coins,
}) {
  final userController = Get.find<UserController>();
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) => Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(9),
      ),
      child: Container(
        width: Get.width,
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          image: DecorationImage(
            image: AssetImage(ActivityAssets.earned_popup_bg),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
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
              SvgPicture.asset(ActivityAssets.gear_cashback_popup_icon),
              kwidth2,
              Text(
                _calculateTotalCoins(earned_coins, gear_coins),
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 64,
                  letterSpacing: -0.2,
                  fontFamily: poppinsFont,
                ),
              ),
              Gap(5),
              Text(
                "Cube coins Earned",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  letterSpacing: -0.4,
                  fontFamily: poppinsFont,
                  color: Color(0xff807F7D),
                ),
              ),
              kheight12,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _CoinsTextWidget(
                    coins: earned_coins.toString(),
                    title: "Post Reward",
                  ),
                  kwidth16,
                  _CoinsTextWidget(
                    coins: gear_coins.toString(),
                    title: "Gear Reward",
                  ),
                ],
              ),
              kheight16,
              Text(
                "You can spend your dopecoins to access special deals from our partner fitness brands.",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                  fontFamily: poppinsFont,
                  color: kblack.withOpacity(0.5),
                ),
                textAlign: TextAlign.center,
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

String _calculateTotalCoins(int earned_coins, int gear_coins) {
  final coins =
      int.parse(earned_coins.toString()) + int.parse(gear_coins.toString());

  return coins.toString();
}

class _CoinsTextWidget extends StatelessWidget {
  final String coins, title;
  const _CoinsTextWidget({
    required this.coins,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: Color(0xffF7F5F2),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
              letterSpacing: -0.4,
              color: Color(0xff807F7D),
            ),
          ),
          Row(
            children: [
              Image.asset(
                AssetImages.coinsIcon,
                height: 21,
                width: 21,
              ),
              kwidth8,
              GradientText(
                text: coins,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 40,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

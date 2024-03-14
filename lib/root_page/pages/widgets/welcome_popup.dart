// ignore_for_file: deprecated_member_use

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/post_activity/pages/widgets/gradient_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../../utils/common_widgets.dart';

void welcomePopup(
  BuildContext context,
) {
  showDialog(
    context: context,
    builder: (BuildContext context) => Dialog(
      // insetPadding: EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        // padding: EdgeInsets.all(8),
        width: Get.width,
        decoration: BoxDecoration(
          color: kwhite,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min, // To make the card compact
            children: [
              GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Icon(Icons.close, color: kblack),
                  ),
                ),
              ),
              SvgPicture.asset(
                AssetImages.welcome_coins_icon,
                height: 150,
                width: 150,
              ),
              kheight8,
              Text(
                "Welcome Bonus",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  letterSpacing: -0.4,
                  fontFamily: poppinsFont,
                ),
              ),
              kheight12,
              GradientText(
                text: "2500",
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w700,
                  fontFamily: poppinsFont,
                  letterSpacing: -0.2,
                ),
              ),
              kheight2,
              Text(
                "Cube coins",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  letterSpacing: -0.2,
                  color: kblack.withOpacity(0.5),
                ),
              ),
              kheight16,
              Text(
                "You can spend your dopecoins to access special deals from our partner fitness brands.",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                  color: kblack.withOpacity(0.5),
                ),
                textAlign: TextAlign.center,
              ),
              kheight25,
              SizedBox(
                height: 44,
                width: 163,
                child: PrimaryButton(
                  title: "Collect",
                  onTap: () async {
                    Get.back();
                  },
                ),
              ),
              kheight20,
            ],
          ),
        ),
      ),
    ),
  );
}
